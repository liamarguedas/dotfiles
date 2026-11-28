<#
.SYNOPSIS
    Links the live config locations on this machine to the files in this repo.

.DESCRIPTION
    Each entry in $Links maps a path inside this repo to the place an app reads
    its config from. Running the script replaces each live path with a link that
    points back into the repo, so editing a config through the app edits the repo
    (and Dropbox syncs it).

    Directories become junctions (no special privilege needed). Files become
    symbolic links, which need Developer Mode or an elevated shell.

    Anything already at a live path that is not the expected link is moved into
    ~\dotfiles-backup-<timestamp>\ before the link is created, so nothing is lost.
    The script is idempotent: links that are already correct are left alone.

.PARAMETER Check
    Only report the state of each link and exit 1 if any is missing or wrong.
    Use it to detect apps that replaced a symlinked file with a regular file.

.EXAMPLE
    .\install.ps1 -Check
    .\install.ps1
#>
[CmdletBinding()]
param([switch]$Check)

$ErrorActionPreference = 'Stop'

$Repo = $PSScriptRoot
$Docs = [Environment]::GetFolderPath('MyDocuments')
$Terminal = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState"

$Links = @(
    @{ Source = 'nvim';                                          Target = "$env:LOCALAPPDATA\nvim" }
    @{ Source = 'wezterm';                                       Target = "$HOME\.config\wezterm" }
    @{ Source = 'powershell\Microsoft.PowerShell_profile.ps1';   Target = "$Docs\PowerShell\Microsoft.PowerShell_profile.ps1" }
    @{ Source = 'powershell\takuya.omp.json';                    Target = "$Docs\PowerShell\takuya.omp.json" }
    @{ Source = 'windowspowershell\Microsoft.PowerShell_profile.ps1'; Target = "$Docs\WindowsPowerShell\Microsoft.PowerShell_profile.ps1" }
    @{ Source = 'shell\config\scoop\config.json';                Target = "$HOME\.config\scoop\config.json" }
    @{ Source = 'windows-terminal\settings.json';                Target = "$Terminal\settings.json" }
    @{ Source = 'home\.gitconfig';                               Target = "$HOME\.gitconfig" }
    @{ Source = 'home\.ideavimrc';                               Target = "$HOME\.ideavimrc" }
    @{ Source = 'home\.config\git\ignore';                       Target = "$HOME\.config\git\ignore" }
    @{ Source = 'vscode\settings.json';                          Target = "$env:APPDATA\Code\User\settings.json" }
    @{ Source = 'opencode\opencode.jsonc';                       Target = "$HOME\.config\opencode\opencode.jsonc" }
    @{ Source = 'claude\CLAUDE.md';                              Target = "$HOME\.claude\CLAUDE.md" }
    @{ Source = 'claude\settings.json';                          Target = "$HOME\.claude\settings.json" }
    @{ Source = 'claude\statusline.ps1';                         Target = "$HOME\.claude\statusline.ps1" }
    @{ Source = 'claude\steering';                               Target = "$HOME\.claude\steering" }
    @{ Source = 'claude\skills';                                 Target = "$HOME\.claude\skills" }
    @{ Source = 'claude\agents';                                 Target = "$HOME\.claude\agents" }
    @{ Source = 'claude\hooks';                                  Target = "$HOME\.claude\hooks" }
)

function Get-LinkTarget($Item) {
    # Windows PowerShell returns Target as an array, pwsh as a string; junctions may carry a \??\ prefix.
    $t = @($Item.Target)[0]
    if (-not $t) { return $null }
    return ($t -replace '^\\\\\?\\|^\\\?\?\\', '').TrimEnd('\')
}

function Get-State($Source, $Target) {
    $item = Get-Item -LiteralPath $Target -Force -ErrorAction SilentlyContinue
    if (-not $item) { return 'missing' }
    if (-not $item.LinkType) { return 'not linked' }
    if ((Get-LinkTarget $item) -ieq $Source.TrimEnd('\')) {
        if (-not (Test-Path -LiteralPath $Source)) { return 'dangling' }
        return 'ok'
    }
    return "wrong target ($(Get-LinkTarget $item))"
}

$backup = Join-Path $HOME ("dotfiles-backup-" + (Get-Date -Format 'yyyyMMdd-HHmmss'))
$bad = 0

foreach ($link in $Links) {
    $source = Join-Path $Repo $link.Source
    $target = $link.Target
    $state = Get-State $source $target

    if ($Check -or $state -eq 'ok') {
        if ($state -ne 'ok') { $bad++ }
        '{0,-14} {1}' -f $state, $target
        continue
    }

    if (-not (Test-Path -LiteralPath $source)) {
        Write-Warning "Repo path $source does not exist, skipping $target"
        $bad++
        continue
    }

    $parent = Split-Path $target -Parent
    if (-not (Test-Path -LiteralPath $parent)) {
        if ($link.Source -like 'windows-terminal*') {
            Write-Warning "Windows Terminal is not installed, skipping $target"
            continue
        }
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }

    $existing = Get-Item -LiteralPath $target -Force -ErrorAction SilentlyContinue
    if ($existing -and $existing.LinkType) {
        # Delete() on a link removes only the link, never the folder it points at.
        $existing.Delete()
    } elseif ($existing) {
        $dest = Join-Path $backup ($target.Substring($HOME.Length).TrimStart('\'))
        New-Item -ItemType Directory -Path (Split-Path $dest -Parent) -Force | Out-Null
        Move-Item -LiteralPath $target -Destination $dest
        "backed up      $target -> $dest"
    }

    $type = if ((Get-Item -LiteralPath $source).PSIsContainer) { 'Junction' } else { 'SymbolicLink' }
    try {
        New-Item -ItemType $type -Path $target -Target $source | Out-Null
        'linked         {0} -> {1}' -f $target, $source
    } catch {
        Write-Warning "Could not link $target ($($_.Exception.Message)). File symlinks need Developer Mode or an elevated shell."
        $bad++
    }
}

if ($bad) { exit 1 }

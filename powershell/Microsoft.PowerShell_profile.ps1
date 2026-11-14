# set PowerShell to UTF-8
[console]::InputEncoding = [console]::OutputEncoding = New-Object System.Text.UTF8Encoding
$env:POWERSHELL_UPDATECHECK = "Off"

Import-Module posh-git
$omp_config = Join-Path $PSScriptRoot "takuya.omp.json"
oh-my-posh init pwsh --config $omp_config | Invoke-Expression

Import-Module -Name Terminal-Icons

# PSReadLine
Set-PSReadLineOption -EditMode Emacs
Set-PSReadLineOption -BellStyle None
Set-PSReadLineKeyHandler -Chord 'Ctrl+d' -Function DeleteChar
Set-PSReadLineOption -PredictionSource History

# Env
$env:GIT_SSH = "C:\Windows\system32\OpenSSH\ssh.exe"

# Alias
Set-Alias -Name vim -Value nvim
Set-Alias ll ls
Set-Alias g git
Set-Alias grep findstr
if (Test-Path 'C:\Program Files\Git\usr\bin\tig.exe') { Set-Alias tig 'C:\Program Files\Git\usr\bin\tig.exe' }
if (Test-Path 'C:\Program Files\Git\usr\bin\less.exe') { Set-Alias less 'C:\Program Files\Git\usr\bin\less.exe' }

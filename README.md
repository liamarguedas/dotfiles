# dotfiles

Liam's Windows configs.
The repo lives in Dropbox (`~/Dropbox/Coding/dotfiles`), and the live config locations on the machine are links into it.
Editing a config through its app edits the repo, Dropbox syncs it, and a commit + push updates GitHub.

## Setup on a new machine

1. Let Dropbox sync `Coding/dotfiles` (or clone this repo anywhere).
2. Enable Developer Mode (Settings > System > For developers), or use an elevated shell.
   File symlinks need it; directory junctions do not.
3. Run:

   ```powershell
   .\install.ps1
   ```

Anything already at a live path is moved to `~\dotfiles-backup-<timestamp>\` before the link is created.
The script is idempotent, so re-running it is safe.

## Linked configs

| Repo path | Live location | Link |
| --- | --- | --- |
| `nvim/` | `%LOCALAPPDATA%\nvim` | junction |
| `wezterm/` | `~\.config\wezterm` | junction |
| `powershell/Microsoft.PowerShell_profile.ps1` | `Documents\PowerShell\` (pwsh 7) | symlink |
| `powershell/takuya.omp.json` | `Documents\PowerShell\` (oh-my-posh theme) | symlink |
| `windowspowershell/Microsoft.PowerShell_profile.ps1` | `Documents\WindowsPowerShell\` (5.1) | symlink |
| `shell/config/scoop/config.json` | `~\.config\scoop\config.json` | symlink |
| `windows-terminal/settings.json` | Windows Terminal `LocalState\settings.json` | symlink |
| `home/.gitconfig` | `~\.gitconfig` | symlink |
| `home/.ideavimrc` | `~\.ideavimrc` | symlink |
| `home/.config/git/ignore` | `~\.config\git\ignore` (global gitignore) | symlink |
| `vscode/settings.json` | `%APPDATA%\Code\User\settings.json` | symlink |
| `opencode/opencode.jsonc` | `~\.config\opencode\opencode.jsonc` | symlink |
| `claude/CLAUDE.md`, `settings.json`, `statusline.ps1` | `~\.claude\` | symlink |
| `claude/steering/`, `claude/skills/`, `claude/agents/`, `claude/hooks/` | `~\.claude\` | junction |

The mapping lives in one place: the `$Links` table at the top of `install.ps1`.
To track a new config, move it into the repo, add a row there, and run the script.

## Not linked

These are kept as reference assets and are installed by hand:
`fonts/`, `cursor/`, `bgs/`, `ohmyposh/` (alternate themes), `cs2/`, `scripts/` (AHK, espanso), `startship.toml` (no shell loads it), and `scoop/Install`.

## Checking for drift

Some apps save by writing a new file and renaming it over the old one, which silently replaces a symlink with a regular file.
Windows Terminal and Claude Code are the likeliest to do this.
Run a check from time to time:

```powershell
.\install.ps1 -Check
```

Every row should say `ok`; the script exits 1 otherwise.
To repair, copy the regular file over the repo copy if it has newer changes, then re-run `.\install.ps1`.

## Caveats

- `.git` is inside Dropbox.
  Dropbox can briefly lock `.git/index.lock`; if a git command fails with "index.lock exists", wait a moment and retry.
  Do not run git on the same repo from two machines at once.
- `claude/settings.json` and `home/.gitconfig` contain machine paths (`C:/Users/Admin/...`, `gh.exe` location).
  Adjust them if the username or install paths differ on another machine.

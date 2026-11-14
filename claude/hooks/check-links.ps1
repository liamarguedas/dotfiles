# SessionStart hook: report dotfiles links that broke since the last session.
# Prints nothing when every link is ok; otherwise its output reaches Claude as session context.

$install = Join-Path $HOME 'Dropbox\Coding\dotfiles\install.ps1'
if (-not (Test-Path -LiteralPath $install)) { exit 0 }

$broken = & $install -Check | Where-Object { $_ -notmatch '^ok\s' }
if ($broken) {
    "Dotfiles links are broken (an app may have replaced a symlink with a regular file)."
    "Tell Liam, and suggest syncing the file into the repo and re-running install.ps1:"
    $broken
}
exit 0

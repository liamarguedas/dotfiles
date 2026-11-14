# PostToolUse hook: format a Python file with ruff after Claude edits it.
# Runs `ruff format` plus safe autofixes, honoring the project's ruff config.
# F401/F841 stay unfixable so an import added one edit before its first use is not deleted.
# Never blocks Claude: always exits 0; lint errors are left for /ship to report.

$raw = [Console]::In.ReadToEnd()
try { $j = $raw | ConvertFrom-Json } catch { exit 0 }

$file = $j.tool_input.file_path
if (-not $file -or $file -notmatch '\.pyi?$' -or -not (Test-Path -LiteralPath $file)) { exit 0 }

$ruff = (Get-Command ruff -ErrorAction SilentlyContinue).Source
if (-not $ruff) { $ruff = Join-Path $HOME '.local\bin\ruff.exe' }
if (-not (Test-Path -LiteralPath $ruff)) { exit 0 }

& $ruff check --fix --extend-unfixable F401,F841 --quiet --exit-zero $file 2>$null | Out-Null
& $ruff format --quiet $file 2>$null | Out-Null
exit 0

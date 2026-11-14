$raw = [Console]::In.ReadToEnd()
try { $j = $raw | ConvertFrom-Json } catch { $j = $null }

$esc = [char]27
$reset = "$esc[0m"

# Yellow from 70%, red from 90%, so pressure on a limit is visible at a glance.
function Color-Pct($text, $pct) {
    if ($pct -ge 90) { return "$esc[31m$text$reset" }
    if ($pct -ge 70) { return "$esc[33m$text$reset" }
    return $text
}

# resets_at arrives as Unix epoch seconds; accept an ISO string too in case the format changes.
function Format-Reset($value, $format) {
    if ($null -eq $value) { return $null }
    try {
        if ($value -is [string] -and $value -notmatch '^\d+$') {
            $t = [DateTimeOffset]::Parse($value)
        } else {
            $t = [DateTimeOffset]::FromUnixTimeSeconds([int64]$value)
        }
        return $t.ToLocalTime().ToString($format)
    } catch { return $null }
}

function Format-Limit($label, $limit, $format) {
    if ($null -eq $limit.used_percentage) { return $null }
    $p = [double]$limit.used_percentage
    $s = Color-Pct ('{0} {1:N0}%' -f $label, $p) $p
    $r = Format-Reset $limit.resets_at $format
    if ($r) { $s += " ($r)" }
    return $s
}

$model = if ($j.model.display_name) { $j.model.display_name } else { 'Claude' }
$parts = @($model)

$dir = if ($j.workspace.current_dir) { $j.workspace.current_dir } else { $j.cwd }
if ($dir) {
    $branch = git -C "$dir" branch --show-current 2>$null
    if ($LASTEXITCODE -eq 0) {
        if (-not $branch) { $branch = git -C "$dir" rev-parse --short HEAD 2>$null }
        $dirty = git -C "$dir" status --porcelain 2>$null | Select-Object -First 1
        if ($branch) { $parts += ($branch + $(if ($dirty) { '*' } else { '' })) }
    }
}

$pct = $j.context_window.used_percentage
$ctx = if ($null -ne $pct) { [double]$pct } else { 0 }
$parts += Color-Pct ('ctx {0:N0}%' -f $ctx) $ctx

$h5 = Format-Limit '5h' $j.rate_limits.five_hour 'HH:mm'
if ($h5) { $parts += $h5 }
$d7 = Format-Limit '7d' $j.rate_limits.seven_day 'ddd HH:mm'
if ($d7) { $parts += $d7 }

# API-equivalent cost of this session at list prices.
$cost = $j.cost.total_cost_usd
if ($null -ne $cost) { $parts += ('${0:N2}' -f [double]$cost) }

$ms = $j.cost.total_duration_ms
if ($null -ne $ms) {
    $span = [TimeSpan]::FromMilliseconds([double]$ms)
    $parts += $(if ($span.TotalHours -ge 1) { '{0}h{1:D2}m' -f [int][math]::Floor($span.TotalHours), $span.Minutes } else { '{0}m' -f $span.Minutes })
}

$added = $j.cost.total_lines_added
$removed = $j.cost.total_lines_removed
if ($null -ne $added -or $null -ne $removed) {
    $parts += ("$esc[32m+{0}$reset $esc[31m-{1}$reset" -f [int]$added, [int]$removed)
}

$parts += (Get-Date -Format 'HH:mm')
[Console]::Out.Write(($parts -join ' | '))

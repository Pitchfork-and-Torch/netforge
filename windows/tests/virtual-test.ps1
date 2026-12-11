$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
Write-Output 'NetForge Windows virtual tests'
& (Join-Path $here 'syntax.ps1')
& (Join-Path $here 'adapters.ps1')
& (Join-Path $here 'config-profiles.ps1')
& (Join-Path $here 'sample-receipt.ps1')

$apply = Join-Path (Split-Path -Parent $here) 'src\NetworkAuto.ps1'
$prevEap = $ErrorActionPreference
$ErrorActionPreference = 'Continue'
try {
    & $apply -DryRun | Out-Null
} finally {
    $ErrorActionPreference = $prevEap
}
Write-Output '  OK: NetworkAuto -DryRun'
$autoSrc = Get-Content -LiteralPath $apply -Raw
if ($autoSrc -match 'shutdown\s+/a') { throw 'NetworkAuto must not call shutdown /a' }
Write-Output '  OK: NetworkAuto does not abort shutdown'
$captive = Join-Path (Split-Path -Parent $here) 'src\Clear-CaptivePortal.ps1'
$captiveSrc = Get-Content -LiteralPath $captive -Raw
if ($captiveSrc -notmatch '/SD\s+\$startDate') { throw 'Clear-CaptivePortal schtasks must pass /SD' }
if ($captiveSrc -notmatch 'LASTEXITCODE') { throw 'Clear-CaptivePortal must check schtasks exit code' }
if ($captiveSrc -match 'Auto-restore scheduled' -and $captiveSrc -notmatch 'LASTEXITCODE -ne 0') {
    throw 'Clear-CaptivePortal must not claim a schedule when schtasks fails'
}
if ($captiveSrc -notmatch 'ResetServerAddresses -ErrorAction Stop') {
    throw 'Clear-CaptivePortal DHCP reset must fail into the captive DNS fallback'
}
if ($captiveSrc -notmatch 'InvariantCulture') {
    throw 'Clear-CaptivePortal schedule must use InvariantCulture for /SD and /ST'
}
Write-Output '  OK: Clear-CaptivePortal /SD and schtasks exit'

$status = Join-Path (Split-Path -Parent $here) 'src\Get-NetForgeStatus.ps1'
$json = & $status -SkipDnsProbe -Json | Out-String
if ($json -notmatch '"tool":\s*"NetForge"') { throw 'status json missing tool' }
if ($json -notmatch '"platform":\s*"windows"') { throw 'status json missing platform' }
Write-Output '  OK: Get-NetForgeStatus -SkipDnsProbe -Json'

Write-Output 'WINDOWS VIRTUAL TESTS OK'

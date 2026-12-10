# AI-assisted: exercise the actual release executable, not a source/config string.
$ErrorActionPreference = 'Stop'
foreach ($manifest in @('windows-packages.sha256', 'embedded-player.sha256')) {
    foreach ($line in Get-Content $manifest) {
        if ($line -notmatch '^([A-Fa-f0-9]{64})  (.+)$') { throw 'Invalid package checksum manifest' }
        if ((Get-FileHash -LiteralPath $Matches[2] -Algorithm SHA256).Hash -ne $Matches[1]) { throw 'Package checksum mismatch' }
    }
}
$stage = Join-Path $env:RUNNER_TEMP 'IMP update feed verification'
New-Item -ItemType Directory -Force $stage | Out-Null
Expand-Archive -LiteralPath ./IMP-Windows-x64-app.zip -DestinationPath $stage -Force
$exe = Join-Path $stage 'IMP.exe'
$output = Join-Path $stage 'feed-report.json'
$passed = $false
for ($attempt = 1; $attempt -le 3; $attempt++) {
    Remove-Item $output -ErrorAction SilentlyContinue
    $process = Start-Process $exe -ArgumentList @('--verify-update-feed', ('"' + $output + '"')) -PassThru
    if (!$process.WaitForExit(60000)) { $process.Kill(); throw 'Packaged updater verification timed out' }
    if (Test-Path $output) {
        Copy-Item $output ./update-feed-result.json -Force
        $report = Get-Content $output -Raw | ConvertFrom-Json
        if ($process.ExitCode -eq 0 -and $report.ok -and $report.offer_probe_available) {
            if ($report.version -ne '0.1.39') { throw 'Wrong app version was packaged' }
            if ($report.repository -ne 'Jenah-Adreas/IMP-Downloads') { throw 'Wrong update repository' }
            if ($report.feed_url -ne 'https://api.github.com/repos/Jenah-Adreas/IMP-Downloads/releases/latest') { throw 'Wrong update feed URL' }
            if (!$report.embedded_player) { throw 'The packaged app has no embedded player' }
            if ($report.offer_probe_full_url -notmatch '^https://github.com/Jenah-Adreas/IMP-Downloads/releases/download/[^/]+/IMP-Windows-x64.zip$') { throw 'The updater did not produce a valid full-package offer' }
            if ($report.offer_probe_compact_url -notmatch '^https://github.com/Jenah-Adreas/IMP-Downloads/releases/download/[^/]+/IMP-Windows-x64-app.zip$') { throw 'The updater did not produce a valid compact-package offer' }
            $passed = $true
            break
        }
    }
    if ($attempt -lt 3) { Start-Sleep -Seconds 2 }
}
if (!$passed) {
    if (Test-Path $output) { Get-Content $output }
    throw 'The actual packaged updater could not read the official release feed and update offers'
}
Write-Output 'PASS: shipping app resolves the official feed, reads a release, parses full/compact update offers, and has its embedded player.'

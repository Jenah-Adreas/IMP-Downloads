# AI-assisted: verify the final component archives and execute their protocol-only entry points.
$ErrorActionPreference = 'Stop'
foreach ($manifest in @('engine.sha256','dolphin.sha256','eden.sha256')) {
    foreach ($line in Get-Content $manifest) {
        if ($line -notmatch '^([A-Fa-f0-9]{64})  (.+)$') { throw 'Invalid component checksum manifest' }
        if ((Get-FileHash -LiteralPath $Matches[2] -Algorithm SHA256).Hash -ne $Matches[1]) { throw 'Component checksum mismatch' }
    }
}
$results = @()
foreach ($engine in @('dolphin','eden')) {
    $archive = if ($engine -eq 'dolphin') { 'IMP-Dolphin-Player-Windows-x64.zip' } else { 'IMP-Switch-Player-Windows-x64.zip' }
    $stage = Join-Path $env:RUNNER_TEMP "IMP native $engine"
    Expand-Archive -LiteralPath $archive -DestinationPath $stage -Force
    $manifest = Get-Content (Join-Path $stage 'imp-engine.json') -Raw | ConvertFrom-Json
    if ($manifest.engine -ne $engine -or $manifest.protocol -ne 1) { throw 'Native manifest identity mismatch' }
    foreach ($entry in $manifest.files.PSObject.Properties) {
        if ($entry.Name -match '(^/|\\|:|(^|/)\.\.(/|$))') { throw 'Unsafe native package path' }
        if ((Get-FileHash -LiteralPath (Join-Path $stage $entry.Name) -Algorithm SHA256).Hash -ne $entry.Value) { throw "Native package file mismatch: $($entry.Name)" }
    }
    $probe = & (Join-Path $stage $manifest.executable) --imp-probe | ConvertFrom-Json
    if ($LASTEXITCODE -or $probe.protocol -ne 1 -or $probe.engine -ne $engine -or !$probe.native_menu -or !$probe.shared_controller) { throw 'Packaged native protocol probe failed' }
    if (!(Test-Path (Join-Path $stage 'SDL3.dll'))) { throw 'Shared input runtime missing' }
    $results += $probe
}
$results | ConvertTo-Json -Depth 5 | Set-Content native-players-result.json
Write-Host 'PASS: final native engine archives, full payload hashes, shared runtime and protocol-only Windows startup.'

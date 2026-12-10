$ErrorActionPreference = 'Stop'
$stage = Join-Path $env:RUNNER_TEMP 'IMP packaged installer verification'
New-Item -ItemType Directory -Path $stage -Force | Out-Null
Expand-Archive -LiteralPath ./IMP-Windows-x64.zip -DestinationPath $stage -Force
Copy-Item -LiteralPath (Join-Path $stage 'Install IMP.ps1') -Destination (Join-Path $stage 'install-windows.ps1')
Copy-Item -LiteralPath ./test-install-windows.ps1 -Destination (Join-Path $stage 'test-install-windows.ps1')
& (Join-Path $stage 'test-install-windows.ps1') | Tee-Object -FilePath ./installer-verification.txt

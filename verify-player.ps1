# AI-assisted: exercise the actual shipping bridge with a harmless stand-in engine.
$ErrorActionPreference = 'Stop'
$root = Join-Path $env:RUNNER_TEMP 'IMP launch sample'
New-Item -ItemType Directory -Force $root | Out-Null
$env:IMP_LAUNCH_FIXTURE = $root
$compilerRoot = Join-Path $env:RUNNER_TEMP 'imp-engine-fixture'
New-Item -ItemType Directory -Force $compilerRoot | Out-Null
@'
using System;
using System.IO;
using System.Threading;
class Engine {
  static void Main(string[] args) {
    string root = Environment.GetEnvironmentVariable("IMP_LAUNCH_FIXTURE");
    File.WriteAllLines(Path.Combine(root,"arguments.txt"), args);
    File.WriteAllText(Path.Combine(root,"started.txt"),"started");
    Thread.Sleep(3000);
    File.WriteAllText(Path.Combine(root,"completed.txt"),"completed");
  }
}
'@ | Set-Content "$compilerRoot/Engine.cs"
Push-Location $compilerRoot
try {
  & "$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\csc.exe" /nologo /target:winexe /out:engine.exe Engine.cs
  $compileCode = $LASTEXITCODE
} finally { Pop-Location }
if ($compileCode) { throw 'Fixture compilation failed' }
Copy-Item "$compilerRoot/engine.exe" "$root/engine.exe" -Force
[IO.File]::WriteAllBytes("$root/bios.bin", (New-Object byte[] (512*1024)))
[IO.File]::WriteAllText("$root/game with spaces.iso",'')
$data = Join-Path $root 'data'
New-Item -ItemType Directory -Force "$data/memcards" | Out-Null
[IO.File]::WriteAllText("$data/memcards/test.ps2", 'preserve-existing-card')
$session = @{
  protocol = 1; boot_bios = $true; game_id = 0; title = 'Launch test'; rom = "$root/game with spaces.iso"
  global = @{ engine = @{ executable = "$root/engine.exe"; sha256 = (Get-FileHash "$root/engine.exe" -Algorithm SHA256).Hash.ToLowerInvariant(); version = '2.8.2-imp.8'; files = @{} }; bios = "$root/bios.bin"; data = $data; settings = @{} }
  settings = @{ resolution = 3; fullscreen = $false }
}
$bridge = Join-Path $PSScriptRoot 'imp-ps2-player.exe'
foreach ($bios in @($true,$false)) {
  Remove-Item "$root/started.txt","$root/completed.txt" -ErrorAction SilentlyContinue
  $session.boot_bios = $bios
  $session.settings.fullscreen = !$bios
  $session | ConvertTo-Json -Depth 10 | Set-Content "$root/session.json" -Encoding utf8
  $process = Start-Process $bridge -ArgumentList @('--session',('"'+"$root/session.json"+'"')) -PassThru
  $until = [datetime]::UtcNow.AddSeconds(15)
  while (!(Test-Path "$root/started.txt") -and [datetime]::UtcNow -lt $until -and !$process.HasExited) { Start-Sleep -Milliseconds 100 }
  if (!(Test-Path "$root/started.txt")) { $process.Kill(); throw 'Bridge did not launch the fixture engine' }
  $process.Refresh()
  if ($process.MainWindowHandle -ne 0) { $process.Kill(); throw 'Bridge unexpectedly created a wrapper window' }
  if (!$process.WaitForExit(20000)) { $process.Kill(); throw 'Bridge did not exit with the engine' }
  if ($process.ExitCode -ne 0 -or !(Test-Path "$root/completed.txt")) { throw 'Bridge did not wait for a successful engine exit' }
  $arguments = Get-Content "$root/arguments.txt"
  if ($arguments -contains '--session' -or $arguments -notcontains '-nogui' -or $arguments -notcontains '-datapath') { throw 'Incorrect engine arguments' }
  if ($bios) {
    if ($arguments -notcontains '-bios' -or $arguments -notcontains '-nofullscreen') { throw 'BIOS/windowed launch incorrect' }
  } else {
    if ($arguments -notcontains '-fullscreen' -or $arguments[-1] -ne $session.rom -or $arguments[-2] -ne '--') { throw 'Game/fullscreen launch incorrect' }
  }
  $ini = Get-Content "$data/PCSX2/inis/PCSX2.ini" -Raw
  foreach ($expected in @('IntegratedPlayer = true','EnablePINE = false','upscale_multiplier = 3','RenderToSeparateWindow = false','CheckAtStartup = false','ControllerProgram = ','ControllerSession = ','ControllerResult = ')) {
    if (!$ini.Contains($expected)) { throw "Configuration did not contain $expected" }
  }
  $deskSession = Get-Content "$data/imp-controller-session.json" -Raw | ConvertFrom-Json
  if ($deskSession.settings.resolution -ne 3 -or $deskSession.boot_bios -ne $bios -or $deskSession.global.data -ne $data) { throw 'Shared controller session lost launch settings' }
  if (Test-Path "$data/imp-controller-result.json") { throw 'A launch unexpectedly wrote a controller mapping result' }
  if ([IO.File]::ReadAllText("$data/memcards/test.ps2") -ne 'preserve-existing-card') { throw 'Existing memory card changed' }
}
Write-Host 'PASS: shipping bridge owns no window, waits for engine exit, passes BIOS/game/fullscreen arguments, enables integrated UI, preserves resolution and memory-card data, and configures the shared controller editor without altering mappings.'

# AI-assisted: native renderer submits mappings through a windowless import bridge.
$env:APPDATA = Join-Path $root 'isolated-roaming'
$sessionPath = "$data/imp-controller-session.json"
foreach ($gameOnly in @($false,$true)) {
  $pad = @{ device = 'XInput-0'; deadzone = 18; bindings = @{ Cross = 'XInput-0/A'; Circle = 'XInput-0/B' } }
  @{pad = $pad; game = $gameOnly} | ConvertTo-Json -Depth 10 | Set-Content "$root/controller-request.json" -Encoding utf8
  $process = Start-Process $bridge -ArgumentList @('--import-controller-session',('"'+$sessionPath+'"'),('"'+"$root/controller-request.json"+'"')) -PassThru
  if (!$process.WaitForExit(10000)) { $process.Kill(); throw 'Headless controller import timed out' }
  if ($process.ExitCode -ne 0 -or $process.MainWindowHandle -ne 0) { throw 'Headless controller import failed or created a window' }
  $saved = Get-Content $sessionPath -Raw | ConvertFrom-Json
  $result = Get-Content "$data/imp-controller-result.json" -Raw | ConvertFrom-Json
  if ($saved.settings.pad.deadzone -ne 18 -or $saved.settings.pad.bindings.Cross -ne 'XInput-0/A') { throw 'Native controller mapping not saved' }
  if ($gameOnly -and $result.rom -ne $session.rom) { throw 'Game controller scope lost' }
  if (!$gameOnly -and ($null -ne $result.rom -or $saved.global.settings.pad.deadzone -ne 18)) { throw 'Global controller scope lost' }
}
$queue = Join-Path $env:APPDATA 'Game Ledger/data/Emulation/PS2/controller-updates'
if ((Get-ChildItem $queue -Filter '*.json').Count -ne 2) { throw 'Controller imports did not queue two scoped IMP updates' }
Write-Host 'PASS: native controller saves are headless, preserve scope and queue app synchronization.'

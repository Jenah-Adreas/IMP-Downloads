# Exercises the shipping installer in an isolated directory; never starts the fixture executable.
$ErrorActionPreference = 'Stop'
$testRoot = Join-Path ([IO.Path]::GetTempPath()) ('IMP-install-tests-' + [guid]::NewGuid().ToString('N'))
$package = Join-Path $testRoot 'download'
$programs = Join-Path $testRoot 'Programs'
$installed = Join-Path $programs 'Game Ledger'
$installer = Join-Path $PSScriptRoot 'install-windows.ps1'
function Assert($Condition, [string] $Message) { if (-not $Condition) { throw $Message } }
function Install-Fixture { & $installer -PackageDirectory $package -ProgramsRoot $programs -SkipShortcut }
try {
    New-Item -ItemType Directory -Path (Join-Path $package 'support/legendary') -Force | Out-Null
    [IO.File]::WriteAllBytes((Join-Path $package 'IMP.exe'), [Text.Encoding]::UTF8.GetBytes('MZ IMP Game Ledger new version'))
    Set-Content -LiteralPath (Join-Path $package 'Read me.txt') -Value 'IMP Windows package'
    foreach ($file in @('legendary.exe','LICENSE.txt','legendary-0.21.1-source.zip')) { Set-Content -LiteralPath (Join-Path $package "support/legendary/$file") -Value 'Fixture support' }
    $fresh = Install-Fixture
    Assert (Test-Path -LiteralPath (Join-Path $installed '.game-ledger-install')) 'Fresh install marker missing'
    $sentinel = Join-Path $installed 'my-unrelated-save.txt'
    Set-Content -LiteralPath $sentinel -Value 'Keep this'
    [IO.File]::WriteAllBytes((Join-Path $installed 'IMP.exe'), [Text.Encoding]::UTF8.GetBytes('MZ IMP Game Ledger old version'))
    Remove-Item -Force -LiteralPath (Join-Path $installed '.game-ledger-install')
    $repair = Install-Fixture
    Assert $repair.RepairedLegacyInstall 'Markerless installation was not recognized'
    Assert (Test-Path -LiteralPath $repair.RecoveryBackup) 'Legacy rollback copies were not retained'
    Assert ((Get-Content -LiteralPath $sentinel -Raw).Trim() -eq 'Keep this') 'Unrelated file changed'
    Assert ((Get-Content -LiteralPath (Join-Path $installed 'IMP.exe') -Raw) -match 'new version') 'Repaired executable missing'
    # Running from the installation must stage files before replacing them.
    & $installer -PackageDirectory $installed -ProgramsRoot $programs -SkipShortcut | Out-Null
    Assert (Test-Path -LiteralPath $sentinel) 'In-place repair removed an unrelated file'
    # A target directory in place of a file forces a mid-transaction failure after IMP.exe.
    [IO.File]::WriteAllBytes((Join-Path $installed 'IMP.exe'), [Text.Encoding]::UTF8.GetBytes('MZ IMP Game Ledger rollback version'))
    Remove-Item -LiteralPath (Join-Path $installed 'Read me.txt')
    New-Item -ItemType Directory -Path (Join-Path $installed 'Read me.txt') | Out-Null
    $failed = $false
    try { Install-Fixture | Out-Null } catch { $failed = $true }
    Assert $failed 'A conflicting target should stop installation'
    Assert ((Get-Content -LiteralPath (Join-Path $installed 'IMP.exe') -Raw) -match 'rollback version') 'Executable was not rolled back'
    Remove-Item -LiteralPath (Join-Path $installed 'Read me.txt')
    Set-Content -LiteralPath (Join-Path $installed 'Read me.txt') -Value 'An unrelated application'
    Remove-Item -Force -LiteralPath (Join-Path $installed '.game-ledger-install')
    Set-Content -LiteralPath (Join-Path $installed 'IMP.exe') -Value 'Unrelated file'
    $failed = $false
    try { Install-Fixture | Out-Null } catch { $failed = $true }
    Assert $failed 'Unrecognized markerless folder was accepted'
    Assert ((Get-Content -LiteralPath (Join-Path $installed 'IMP.exe') -Raw).Trim() -eq 'Unrelated file') 'Unrecognized folder was modified'
    if ($env:OS -eq 'Windows_NT') {
        # Verify actual Windows Start menu COM shortcut creation, not a mocked shortcut.
        Set-Content -LiteralPath (Join-Path $installed '.game-ledger-install') -Value 'IMP Windows installation'
        $links = Join-Path $testRoot 'Shortcuts'
        $result = & $installer -PackageDirectory $package -ProgramsRoot $programs -ShortcutDirectory $links
        $shell = New-Object -ComObject WScript.Shell
        Assert ($shell.CreateShortcut($result.Shortcut).TargetPath -eq (Join-Path $installed 'IMP.exe')) 'Start menu shortcut points to the wrong app'
    }
    'Installer tests passed: fresh install, markerless recovery, in-place staging, preservation, rollback and unrelated-folder rejection.'
} finally { if (Test-Path -LiteralPath $testRoot) { Remove-Item -LiteralPath $testRoot -Recurse -Force } }

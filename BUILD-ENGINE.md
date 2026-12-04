# Building the IMP integrated PS2 engine (AI-assisted)

License: PCSX2 and these engine modifications are GPL-3.0-or-later. Credits and
third-party notices are retained in COPYING.GPLv3, player/docs/ThirdPartyLicenses.html
and the original source archive. No proprietary IMP application source is needed.

The engine ZIP supplies `source/pcsx2-v2.8.2.tar` (original source),
`source/ffmpeg8-compat.patch`, `source/integrated-player.patch`, `source.json`, and
`source/ps2-integrated-prototype.yml` (the exact Windows build workflow). The two
patches together produce the modified engine. Patch files have Windows line endings.

Use Windows x64 with Visual Studio 2022 C++ tools, MSBuild, ClangCL, Git, and 7-Zip.
Open Developer PowerShell in the extracted engine archive and run:

```powershell
$ErrorActionPreference = 'Stop'
$bundle = (Resolve-Path .).Path
$pin = Get-Content source.json -Raw | ConvertFrom-Json
git clone --depth 1 --branch $pin.ref $pin.repository engine-src
if ($LASTEXITCODE) { throw 'Checkout failed' }
if ((git -C engine-src rev-parse HEAD).Trim() -ne $pin.commit) { throw 'Wrong engine revision' }
foreach ($patch in @('ffmpeg8-compat.patch','integrated-player.patch')) {
    git -C engine-src apply (Join-Path $bundle "source/$patch")
    if ($LASTEXITCODE) { throw "Patch failed: $patch" }
}
Invoke-WebRequest $pin.dependencies_url -OutFile dependencies.7z
if ((Get-FileHash dependencies.7z -Algorithm SHA256).Hash.ToLowerInvariant() -ne $pin.dependencies_sha256) { throw 'Dependency hash mismatch' }
& 'C:/Program Files/7-Zip/7z.exe' x dependencies.7z -oengine-src/deps -y
if ($LASTEXITCODE) { throw 'Extraction failed' }
$clang = (Get-Command clang-cl.exe).Source
$llvm = Split-Path (Split-Path $clang)
$version = [regex]::Match((& $clang --version | Select-Object -First 1), '\d+\.\d+\.\d+').Value
"<Project><PropertyGroup><LLVMInstallDir>$llvm\</LLVMInstallDir><LLVMToolsVersion>$version</LLVMToolsVersion></PropertyGroup></Project>" | Set-Content engine-src/Directory.Build.props
msbuild engine-src/PCSX2_qt.sln /m:2 /v:minimal '/p:Configuration=Release Clang' /p:Platform=x64
if ($LASTEXITCODE) { throw 'Build failed' }
```

The resulting executable is in engine-src/bin, along with resources and runtime
libraries copied by the solution's build rules. The supplied workflow documents
packaging and dependency-layout normalization. The full original source tree is
also available offline in source/pcsx2-v2.8.2.tar; it can be extracted instead of
cloning, though the generated Git version label may then differ.

The dependency archive is hash-pinned in source.json. Sources, versions, download
hashes, patches and build instructions for those dependencies are included in the
original engine tree under `.github/workflows/scripts/windows/build-dependencies.bat`
and `.github/workflows/scripts/common/`. These permit rebuilding the dependencies
rather than using the prebuilt archive. Preserve their respective licenses when
redistributing. The source tar includes their vendored source and licensing material.

To enable IMP's menu in a configuration, set `[IMP] IntegratedPlayer = true`.
Normal IMP launches write this setting automatically. The installed Rust bridge
only prepares configuration, starts this executable and waits for exit. It does not
render an overlay, move the game window or send pause/menu keys.

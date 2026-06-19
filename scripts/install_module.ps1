param(
    [ValidateSet("Debug", "Release")]
    [string]$Configuration = "Release",
    [string]$VrcftCustomLibs = "$env:APPDATA\VRCFaceTracking\CustomLibs",
    [string]$ModuleDirName = "b24a50f2-36bd-4a56-88f0-daa2a3727b5d"
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
& (Join-Path $PSScriptRoot "package_release.ps1") -Configuration $Configuration

$packageRoot = Join-Path $repoRoot "artifacts\package\DreamAirTracking.VrcftModule"
$moduleDir = Join-Path $VrcftCustomLibs $ModuleDirName
New-Item -ItemType Directory -Force -Path $moduleDir | Out-Null
Copy-Item -Force -Path (Join-Path $packageRoot "*") -Destination $moduleDir

Write-Host "Installed DreamAirTracking VRCFT module to:"
Write-Host "  $moduleDir"
Write-Host "Restart VRCFaceTracking after installing."


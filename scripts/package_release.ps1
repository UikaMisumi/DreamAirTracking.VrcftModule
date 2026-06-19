param(
    [ValidateSet("Debug", "Release")]
    [string]$Configuration = "Release",
    [string]$Version = "0.1.0"
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
& (Join-Path $PSScriptRoot "build.ps1") -Configuration $Configuration

$projectOut = Join-Path $repoRoot "src\DreamAirTracking.VrcftModule\bin\$Configuration\net7.0"
$dll = Join-Path $projectOut "DreamAirTracking.VrcftModule.dll"
$pdb = Join-Path $projectOut "DreamAirTracking.VrcftModule.pdb"
if (!(Test-Path $dll)) {
    throw "Module DLL was not produced: $dll"
}

$dist = Join-Path $repoRoot "artifacts\dist"
$packageRoot = Join-Path $repoRoot "artifacts\package\DreamAirTracking.VrcftModule"
Remove-Item -Recurse -Force $packageRoot -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $packageRoot | Out-Null

Copy-Item -Force $dll (Join-Path $packageRoot "DreamAirTracking.VrcftModule.dll")
if (Test-Path $pdb) {
    Copy-Item -Force $pdb (Join-Path $packageRoot "DreamAirTracking.VrcftModule.pdb")
}

$hash = (Get-FileHash (Join-Path $packageRoot "DreamAirTracking.VrcftModule.dll") -Algorithm SHA256).Hash
$moduleJson = [ordered]@{
    InstallationState = 0
    ModuleId = "b24a50f2-36bd-4a56-88f0-daa2a3727b5d"
    LastUpdated = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")
    Version = $Version
    Downloads = 0
    Ratings = 0
    Rating = 0
    AuthorName = "DreamAirTracking"
    ModuleName = "DreamAirTracking"
    ModuleDescription = "Dream Air eye tracking bridge for VRCFaceTracking. Receives DreamAirTracking UDP eye packets on 127.0.0.1:9400."
    UsageInstructions = "Start BrokenEye, start the DreamAirTracking app runtime, then start VRCFaceTracking with this module enabled. This module provides eye gaze, openness, and optional pupil diameter. Keep SRanipal or another module for face/lip tracking if needed."
    DownloadUrl = "https://github.com/UikaMisumi/DreamAirTracking.VrcftModule/releases/latest"
    ModulePageUrl = "https://github.com/UikaMisumi/DreamAirTracking.VrcftModule"
    DllFileName = "DreamAirTracking.VrcftModule.dll"
    FileHash = $hash
} | ConvertTo-Json -Depth 4
Set-Content -Encoding UTF8 -Path (Join-Path $packageRoot "module.json") -Value $moduleJson

New-Item -ItemType Directory -Force $dist | Out-Null
$zip = Join-Path $dist "DreamAirTracking.VrcftModule-v$Version.zip"
if (Test-Path $zip) {
    Remove-Item -Force $zip
}
Compress-Archive -Path (Join-Path $packageRoot "*") -DestinationPath $zip -CompressionLevel Optimal
$zipHash = Get-FileHash $zip -Algorithm SHA256
Set-Content -Encoding ASCII -Path "$zip.sha256" -Value "$($zipHash.Hash)  $(Split-Path $zip -Leaf)"

Write-Host "Release package:"
Write-Host "  $zip"
Write-Host "  $zip.sha256"
Write-Host "SHA256: $($zipHash.Hash)"


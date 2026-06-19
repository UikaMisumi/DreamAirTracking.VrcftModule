param(
    [string]$Tag = "5.2.3.0"
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$externalRoot = Join-Path $repoRoot ".external"
$sdkDir = Join-Path $externalRoot "VRCFaceTracking-$Tag"
$coreProject = Join-Path $sdkDir "VRCFaceTracking.Core\VRCFaceTracking.Core.csproj"

if (Test-Path $coreProject) {
    Write-Host "VRCFaceTracking SDK already available: $sdkDir"
    exit 0
}

New-Item -ItemType Directory -Force $externalRoot | Out-Null
$zip = Join-Path $externalRoot "VRCFaceTracking-$Tag.zip"
$extract = Join-Path $externalRoot "_extract"
Remove-Item -Recurse -Force $extract -ErrorAction SilentlyContinue

$url = "https://github.com/benaclejames/VRCFaceTracking/archive/refs/tags/$Tag.zip"
Write-Host "Downloading VRCFaceTracking SDK $Tag from $url"
Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $zip
Expand-Archive -Force $zip $extract

$downloaded = Get-ChildItem $extract -Directory | Select-Object -First 1
if ($null -eq $downloaded) {
    throw "Could not find extracted VRCFaceTracking source."
}

Move-Item -Force $downloaded.FullName $sdkDir
Remove-Item -Recurse -Force $extract

if (!(Test-Path $coreProject)) {
    throw "VRCFaceTracking.Core project not found after bootstrap: $coreProject"
}

Write-Host "Bootstrapped VRCFaceTracking SDK: $sdkDir"


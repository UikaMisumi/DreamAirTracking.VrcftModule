param(
    [ValidateSet("Debug", "Release")]
    [string]$Configuration = "Release"
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
& (Join-Path $PSScriptRoot "bootstrap_vrcft_sdk.ps1")
dotnet build (Join-Path $repoRoot "DreamAirTracking.VrcftModule.sln") -c $Configuration


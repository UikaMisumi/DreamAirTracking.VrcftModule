# DreamAirTracking VRCFT Module

DreamAirTracking VRCFT Module is the VRCFaceTracking side of the Dream Air eye tracking pipeline.

```text
Dream Air + BrokenEye
  -> DreamAirTracking App
  -> UDP 127.0.0.1:9400
  -> DreamAirTracking VRCFT Module
  -> VRCFaceTracking
  -> VRChat eye slot
```

The module listens for DreamAirTracking runtime packets and writes:

- left/right gaze
- left/right openness
- optional pupil diameter
- optional eye-wide / eye-squint expression shapes when enabled

It is intended to coexist with SRanipal or another face/lip module. By default DreamAirTracking should own only the eye slot.

## Install

1. Download the latest release zip from:

   https://github.com/UikaMisumi/DreamAirTracking.VrcftModule/releases/latest

2. Extract the zip into:

```text
%APPDATA%\VRCFaceTracking\CustomLibs\b24a50f2-36bd-4a56-88f0-daa2a3727b5d\
```

3. The folder should contain:

```text
DreamAirTracking.VrcftModule.dll
DreamAirTracking.VrcftModule.pdb
module.json
```

4. Restart VRCFaceTracking and enable the `DreamAirTracking` module.
5. Start BrokenEye, then start eye tracking in the DreamAirTracking app.

Expected ports:

```text
DreamAirTracking app -> VRCFT module: UDP 127.0.0.1:9400
DreamAirTracking app monitor:        UDP 127.0.0.1:9401
BrokenEye input to app:              HTTP 127.0.0.1:5555
```

## Build From Source

Requirements:

- .NET SDK 7
- Network access for the first build, to download VRCFaceTracking `5.2.3.0` source into `.external/`

```powershell
.\scripts\build.ps1 -Configuration Release
```

Create a release package:

```powershell
.\scripts\package_release.ps1 -Configuration Release -Version 0.1.0
```

Install locally for testing:

```powershell
.\scripts\install_module.ps1 -Configuration Release
```

## Runtime Configuration

Environment variables:

```text
DREAMAIR_VRCFT_UDP_PORT=9400
DREAMAIR_VRCFT_ENABLE_EYE_TRACKING=true
DREAMAIR_VRCFT_ENABLE_EYE_EXPRESSION=false
DREAMAIR_VRCFT_ENABLE_PUPIL_DIAMETER=true
DREAMAIR_VRCFT_X_SIGN=1
DREAMAIR_VRCFT_Y_SIGN=1
DREAMAIR_VRCFT_X_GAIN=1
DREAMAIR_VRCFT_Y_GAIN=1
DREAMAIR_VRCFT_X_OFFSET=0
DREAMAIR_VRCFT_Y_OFFSET=0
```

The DreamAirTracking app can also write runtime output trim settings to:

```text
%LOCALAPPDATA%\DreamAirTracking\vrcft_output_options.json
```

## Related

- Main app: https://github.com/UikaMisumi/DreamAirTracking
- Public model package: https://huggingface.co/Sumirui/dreamairtracking-dreamair-main-current
- VRCFaceTracking: https://github.com/benaclejames/VRCFaceTracking


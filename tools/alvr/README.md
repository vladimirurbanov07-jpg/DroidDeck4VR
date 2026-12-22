# ALVR ARM64 experiment

`apply-arm64-layout-patch.sh` applies a small patch to ALVR revision
`d20d507b1f7184702f59f93730c1ffeaa14e8df5`. It changes SteamVR/OpenVR paths
from `linux64` to `linuxarm64` when the ALVR components are built for AArch64.

Apply it to a clean checkout of that exact ALVR revision:

```sh
git clone https://github.com/alvr-org/ALVR.git alvr
git -C alvr checkout d20d507b1f7184702f59f93730c1ffeaa14e8df5
bash tools/alvr/apply-arm64-layout-patch.sh alvr
```

This is only a path-layout step. It does not provide ARM64 FFmpeg/x264
dependencies, connect ALVR to DroidDeck's Android MediaCodec bridge, or make
the external-headset mode functional. Building and testing with a Quest remain
outstanding.

# ALVR ARM64 experiment

`apply-arm64-layout-patch.sh` applies an experimental patch to ALVR revision
`d20d507b1f7184702f59f93730c1ffeaa14e8df5`. It changes SteamVR/OpenVR paths
to `linuxarm64` on AArch64 and adds a Linux V4L2 M2M encoder path. When
`DD_VENC_SOCKET` is set, ALVR uses FFmpeg's `h264_v4l2m2m` or
`hevc_v4l2m2m` encoder with `/dev/video-enc0`, provided by DroidDeck's preload
and Android MediaCodec bridge. The script also installs a small FFmpeg patch
into ALVR's `xtask/patches`; ALVR applies it when preparing its pinned FFmpeg
n8.1 source, because upstream FFmpeg otherwise scans `/dev` and never sees the
preload-only device.

Apply it to a clean checkout of that exact ALVR revision:

```sh
git clone https://github.com/alvr-org/ALVR.git alvr
git -C alvr checkout d20d507b1f7184702f59f93730c1ffeaa14e8df5
bash tools/alvr/apply-arm64-layout-patch.sh alvr
```

The patch does not provide prebuilt ARM64 FFmpeg/x264 dependencies or launch
ALVR from DroidDeck. The V4L2 path is experimental: it copies GPU-converted
NV12 frames through CPU memory and starts at a 30 Mbit/s target. The FFmpeg
patch forwards ALVR's runtime bitrate changes through the V4L2 control to
MediaCodec. The FFmpeg patch and end-to-end encoder path have not been built or
tested; neither the ALVR server build nor streaming to a Quest has been
verified.

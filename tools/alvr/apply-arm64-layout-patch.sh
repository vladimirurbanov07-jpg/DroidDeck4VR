#!/usr/bin/env bash
set -euo pipefail

source_dir=${1:?Usage: apply-arm64-layout-patch.sh /path/to/ALVR}
script_dir=$(cd "$(dirname "$0")" && pwd)
expected_revision=d20d507b1f7184702f59f93730c1ffeaa14e8df5
actual_revision=$(git -C "$source_dir" rev-parse HEAD)

if [[ "$actual_revision" != "$expected_revision" ]]; then
    printf 'Expected ALVR revision %s, found %s\n' "$expected_revision" "$actual_revision" >&2
    exit 1
fi

patch_file="$script_dir/patches/arm64-server.patch"
git -C "$source_dir" apply --unidiff-zero --check "$patch_file"
git -C "$source_dir" apply --unidiff-zero "$patch_file"
cp "$script_dir/patches/ffmpeg-v4l2-device.patch" \
    "$source_dir/alvr/xtask/patches/0007-droiddeck-v4l2-device.patch"

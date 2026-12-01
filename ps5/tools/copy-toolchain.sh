#!/usr/bin/env bash
# Copy the PS5 toolchain this title builds with out of the shared re:Blue
# folder (~/bluedragon-ps5) into toolchain/ in this checkout (ignored by git),
# so Fable 2 builds from its own copy. The original is left untouched.
#
#   ps5/tools/copy-toolchain.sh [source folder, default ~/bluedragon-ps5]
#
# Copies the built PS5 payload SDK (PS5_VulkanTemplate/.deps/native/
# ps5-payload-sdk) and PS5_Vulkan (with its RADV release archive and host
# tools). ps5/build.sh uses toolchain/ when it's there.
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
src=${1:-$HOME/bluedragon-ps5}
dst=$root/toolchain
sdk_src=$src/PS5_VulkanTemplate/.deps/native/ps5-payload-sdk
vulkan_src=$src/PS5_Vulkan
[[ -f $sdk_src/toolchain/prospero.cmake ]] || { echo "no built payload SDK at $sdk_src" >&2; exit 2; }
[[ -f $vulkan_src/.deps/native/radv-release/lib/libvulkan_radeon.ps5.a ]] ||
    { echo "no RADV release archive in $vulkan_src" >&2; exit 2; }
echo "sizes:"
du -sh "$sdk_src" "$vulkan_src"
mkdir -p "$dst"
echo "copying the payload SDK..."
rm -rf "$dst/ps5-payload-sdk.tmp"
cp -a "$sdk_src" "$dst/ps5-payload-sdk.tmp"
rm -rf "$dst/ps5-payload-sdk"
mv "$dst/ps5-payload-sdk.tmp" "$dst/ps5-payload-sdk"
echo "copying PS5_Vulkan..."
rm -rf "$dst/PS5_Vulkan.tmp"
cp -a "$vulkan_src" "$dst/PS5_Vulkan.tmp"
rm -rf "$dst/PS5_Vulkan"
mv "$dst/PS5_Vulkan.tmp" "$dst/PS5_Vulkan"
# Anything still pointing back into the source folder.
links=$(find "$dst" -type l -lname "$src/*" 2>/dev/null | head -20 || true)
if [[ -n $links ]]; then
    echo "note: these links still point into $src:" >&2
    echo "$links" >&2
fi
refs=$(grep -rIl --exclude-dir=.git -e "$src" "$dst/ps5-payload-sdk/toolchain" "$dst/PS5_Vulkan/tools" \
    "$dst/PS5_Vulkan/tooling" 2>/dev/null | head -20 || true)
if [[ -n $refs ]]; then
    echo "note: these files mention $src:" >&2
    echo "$refs" >&2
fi
du -sh "$dst"
echo "done: ps5/build.sh now builds with $dst"

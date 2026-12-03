#!/usr/bin/env bash
# Purge dependency libraries that are not aarch64, including symlinks whose
# resolved target is incompatible.
set -ex

READELF=/opt/ohos-sdk/linux/native/llvm/bin/llvm-readelf
purged=0

for f in /opt/deps/lib/*.so*; do
    [ -e "$f" ] || { [ -L "$f" ] || continue; }
    target="$f"
    if [ -L "$f" ]; then
        target=$(readlink -f "$f" 2>/dev/null || true)
        [ -n "$target" ] || { rm -f "$f"; purged=$((purged+1)); continue; }
    fi
    arch=$($READELF -h "$target" 2>/dev/null | awk '/Machine:/{print tolower($0)}')
    if ! echo "$arch" | grep -q aarch64; then
        echo "=== Purging incompatible lib: $f -> $target ($arch) ==="
        rm -f "$f"
        purged=$((purged+1))
    fi
done

echo "=== Purged $purged incompatible libs ==="
ls -la /opt/deps/lib/ 2>/dev/null || true

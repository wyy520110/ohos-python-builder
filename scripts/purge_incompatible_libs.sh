#!/usr/bin/env bash
# Purge dependency .so files whose architecture is NOT aarch64.
# The ohos-deps artifact may contain libs built by an earlier, broken
# build (e.g. host-arch zlib). Purging them lets the per-dep build
# scripts rebuild correctly for the OHOS aarch64 target.
set -ex

READELF=/opt/ohos-sdk/linux/native/llvm/bin/llvm-readelf

purged=0
for f in /opt/deps/lib/*.so*; do
    [ -f "$f" ] || continue
    [ -L "$f" ] && continue
    arch=$($READELF -h "$f" 2>/dev/null | awk '/Machine:/{print tolower($0)}')
    if ! echo "$arch" | grep -q aarch64; then
        echo "=== Purging incompatible lib: $f ($arch) ==="
        rm -f "$f"
        # remove same-name symlinks too
        base=$(basename "$f")
        for l in /opt/deps/lib/${base}.*; do
            [ -L "$l" ] && rm -f "$l"
        done
        purged=$((purged+1))
    fi
done

echo "=== Purged $purged incompatible libs ==="
ls -la /opt/deps/lib/ 2>/dev/null || true

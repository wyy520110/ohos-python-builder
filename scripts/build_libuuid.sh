#!/usr/bin/env bash
# Build util-linux (libuuid only) for OHOS ARM64
set -euxo pipefail

DEPS_DIR=/opt/deps
WORKDIR=${GITHUB_WORKSPACE:-/home/runner/work/ohos-python-builder/ohos-python-builder}
SDK=/opt/ohos-sdk/linux/native
CC=/bin/clang
AR=$SDK/llvm/bin/llvm-ar
RANLIB=$SDK/llvm/bin/llvm-ranlib
READELF=$SDK/llvm/bin/llvm-readelf

arch_ok() {
    for f in "$@"; do
        [ -f "$f" ] || return 1
        LC_ALL=C "$READELF" -h "$f" 2>/dev/null | grep -Eq '^[[:space:]]*Machine:[[:space:]]+AArch64[[:space:]]*$' || return 1
    done
}

if arch_ok "$DEPS_DIR"/lib/libuuid.so*; then
    echo '=== libuuid AArch64 already built, skipping ==='
    exit 0
fi
rm -f "$DEPS_DIR"/lib/libuuid.so* "$DEPS_DIR"/lib/libuuid.a

cd "$WORKDIR"
mkdir -p deps && cd deps
if [ ! -d util-linux-2.41.3 ]; then
    curl -fL --retry 3 -o util-linux-2.41.3.tar.gz https://mirrors.kernel.org/pub/linux/utils/util-linux/v2.41/util-linux-2.41.3.tar.gz
    tar -xzf util-linux-2.41.3.tar.gz
    rm -f util-linux-2.41.3.tar.gz
fi

cd util-linux-2.41.3
make distclean >/dev/null 2>&1 || true
./configure --host=aarch64-linux-gnu --build=x86_64-linux-gnu --prefix="$DEPS_DIR" \
    CC="$CC" AR="$AR" RANLIB="$RANLIB" CFLAGS='-fPIC' \
    --disable-all-programs --enable-libuuid --disable-pylibmount
make -j"$(nproc)"
make install

arch_ok "$DEPS_DIR"/lib/libuuid.so* || { echo 'ERROR: libuuid is not AArch64' >&2; exit 1; }
echo '=== libuuid AArch64 build complete ==='

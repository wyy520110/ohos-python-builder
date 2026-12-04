#!/usr/bin/env bash
# Build xz (liblzma) for OHOS ARM64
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

if arch_ok "$DEPS_DIR"/lib/liblzma.so*; then
    echo '=== liblzma AArch64 already built, skipping ==='
    exit 0
fi
rm -f "$DEPS_DIR"/lib/liblzma.so* "$DEPS_DIR"/lib/liblzma.a

cd "$WORKDIR"
mkdir -p deps && cd deps
if [ ! -d xz-5.8.1 ]; then
    curl -fL --retry 3 -o xz-5.8.1.tar.gz https://github.com/tukaani-project/xz/releases/download/v5.8.1/xz-5.8.1.tar.gz
    tar -xzf xz-5.8.1.tar.gz
    rm -f xz-5.8.1.tar.gz
fi

cd xz-5.8.1
make distclean >/dev/null 2>&1 || true
./configure --host=aarch64-linux-gnu --build=x86_64-linux-gnu --prefix="$DEPS_DIR" \
    CC="$CC" AR="$AR" RANLIB="$RANLIB" CFLAGS='-fPIC'
make -j"$(nproc)"
make install

arch_ok "$DEPS_DIR"/lib/liblzma.so* || { echo 'ERROR: liblzma is not AArch64' >&2; exit 1; }
echo '=== liblzma AArch64 build complete ==='

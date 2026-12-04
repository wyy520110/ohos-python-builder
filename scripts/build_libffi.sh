#!/usr/bin/env bash
# Build libffi for OHOS ARM64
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

if arch_ok "$DEPS_DIR"/lib/libffi.so*; then
    echo '=== libffi AArch64 already built, skipping ==='
    exit 0
fi
rm -f "$DEPS_DIR"/lib/libffi.so* "$DEPS_DIR"/lib/libffi.a

cd "$WORKDIR"
mkdir -p deps && cd deps
if [ ! -d libffi-3.5.2 ]; then
    curl -fL --retry 3 -o libffi-3.5.2.tar.gz https://github.com/libffi/libffi/releases/download/v3.5.2/libffi-3.5.2.tar.gz
    tar -xzf libffi-3.5.2.tar.gz
    rm -f libffi-3.5.2.tar.gz
fi

cd libffi-3.5.2
make distclean >/dev/null 2>&1 || true
./configure --host=aarch64-linux-gnu --build=x86_64-linux-gnu --prefix="$DEPS_DIR" \
    CC="$CC" AR="$AR" RANLIB="$RANLIB" CFLAGS='-fPIC'
make -j"$(nproc)"
make install

arch_ok "$DEPS_DIR"/lib/libffi.so* || { echo 'ERROR: libffi is not AArch64' >&2; exit 1; }
echo '=== libffi AArch64 build complete ==='

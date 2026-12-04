#!/usr/bin/env bash
# Build gdbm for OHOS ARM64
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

if arch_ok "$DEPS_DIR"/lib/libgdbm.so* && arch_ok "$DEPS_DIR"/lib/libgdbm_compat.so*; then
    echo '=== gdbm AArch64 already built, skipping ==='
    exit 0
fi
rm -f "$DEPS_DIR"/lib/libgdbm.so* "$DEPS_DIR"/lib/libgdbm_compat.so* "$DEPS_DIR"/lib/libgdbm.a

cd "$WORKDIR"
mkdir -p deps && cd deps
if [ ! -d gdbm-1.26 ]; then
    curl -fL --retry 3 -o gdbm-1.26.tar.gz https://ftp.gnu.org/gnu/gdbm/gdbm-1.26.tar.gz
    tar -xzf gdbm-1.26.tar.gz
    rm -f gdbm-1.26.tar.gz
fi

cd gdbm-1.26
make distclean >/dev/null 2>&1 || true
./configure --host=aarch64-linux-gnu --build=x86_64-linux-gnu --prefix="$DEPS_DIR" \
    CC="$CC" AR="$AR" RANLIB="$RANLIB" CFLAGS='-fPIC' \
    --enable-libgdbm-compat --disable-gdbm-tools
make -j"$(nproc)"
make install

ln -sf gdbm/ndbm.h "$DEPS_DIR/include/ndbm.h" 2>/dev/null || true

arch_ok "$DEPS_DIR"/lib/libgdbm.so* "$DEPS_DIR"/lib/libgdbm_compat.so* || { echo 'ERROR: gdbm is not AArch64' >&2; exit 1; }
echo '=== gdbm AArch64 build complete ==='

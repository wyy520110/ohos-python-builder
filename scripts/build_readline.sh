#!/usr/bin/env bash
# Build readline for OHOS ARM64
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

if arch_ok "$DEPS_DIR"/lib/libreadline.so*; then
    echo '=== readline AArch64 already built, skipping ==='
    exit 0
fi
rm -f "$DEPS_DIR"/lib/libreadline.so* "$DEPS_DIR"/lib/libhistory.so*

cd "$WORKDIR"
mkdir -p deps && cd deps
if [ ! -d readline-8.3 ]; then
    curl -fL --retry 3 -o readline-8.3.tar.gz https://ftp.gnu.org/gnu/readline/readline-8.3.tar.gz
    tar -xzf readline-8.3.tar.gz
    rm -f readline-8.3.tar.gz
fi

cd readline-8.3
make distclean >/dev/null 2>&1 || true
./configure --host=aarch64-linux-gnu --build=x86_64-linux-gnu --prefix="$DEPS_DIR" \
    CC="$CC" AR="$AR" RANLIB="$RANLIB" CFLAGS='-fPIC' \
    CPPFLAGS="-I$DEPS_DIR/include" LDFLAGS="-L$DEPS_DIR/lib" \
    --with-curses
cd shlib
make -j"$(nproc)"
cd ..
make install

arch_ok "$DEPS_DIR"/lib/libreadline.so* || { echo 'ERROR: readline is not AArch64' >&2; exit 1; }
echo '=== readline AArch64 build complete ==='

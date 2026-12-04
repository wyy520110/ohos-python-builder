#!/usr/bin/env bash
# Build SQLite for OHOS ARM64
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

if arch_ok "$DEPS_DIR"/lib/libsqlite3.so*; then
    echo '=== sqlite AArch64 already built, skipping ==='
    exit 0
fi
rm -f "$DEPS_DIR"/lib/libsqlite3.so* "$DEPS_DIR"/lib/libsqlite3.a

cd "$WORKDIR"
mkdir -p deps && cd deps
SQLITE_VER=3450100
SQLITE_DIR=sqlite-autoconf-$SQLITE_VER
if [ ! -d "$SQLITE_DIR" ]; then
    curl -fL --retry 3 -o "$SQLITE_DIR.tar.gz" "https://www.sqlite.org/2024/$SQLITE_DIR.tar.gz"
    tar -xzf "$SQLITE_DIR.tar.gz"
    rm -f "$SQLITE_DIR.tar.gz"
fi

cd "$SQLITE_DIR"
make distclean >/dev/null 2>&1 || true
./configure --host=aarch64-linux-gnu --build=x86_64-linux-gnu --prefix="$DEPS_DIR" \
    CC="$CC" AR="$AR" RANLIB="$RANLIB" CFLAGS='-fPIC' \
    --disable-readline
make -j"$(nproc)"
make install

arch_ok "$DEPS_DIR"/lib/libsqlite3.so* || { echo 'ERROR: sqlite is not AArch64' >&2; exit 1; }
echo '=== sqlite AArch64 build complete ==='

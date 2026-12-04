#!/usr/bin/env bash
# Build ncurses for OHOS ARM64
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

if arch_ok "$DEPS_DIR"/lib/libncursesw.so*; then
    echo '=== ncurses AArch64 already built, skipping ==='
    exit 0
fi
rm -f "$DEPS_DIR"/lib/libncursesw.so* "$DEPS_DIR"/lib/libtinfo.so* "$DEPS_DIR"/lib/libpanelw.so*

cd "$WORKDIR"
mkdir -p deps && cd deps
if [ ! -d ncurses-6.5 ]; then
    curl -fL --retry 3 -o ncurses-6.5.tar.gz https://ftp.gnu.org/gnu/ncurses/ncurses-6.5.tar.gz
    tar -xzf ncurses-6.5.tar.gz
    rm -f ncurses-6.5.tar.gz
fi

cd ncurses-6.5
make distclean >/dev/null 2>&1 || true
# --with-build-cc: terminfo 工具用宿主编译器构建，库用交叉编译器
./configure --host=aarch64-linux-gnu --build=x86_64-linux-gnu --prefix="$DEPS_DIR" \
    CC="$CC" AR="$AR" RANLIB="$RANLIB" CFLAGS='-fPIC' \
    --with-build-cc=cc \
    --enable-widec --with-shared --without-debug \
    --with-terminfo-dirs="$DEPS_DIR/share/terminfo"
make -j"$(nproc)"
make install

cp -r misc/terminfo "$DEPS_DIR/share/" 2>/dev/null || true

arch_ok "$DEPS_DIR"/lib/libncursesw.so* || { echo 'ERROR: ncurses is not AArch64' >&2; exit 1; }
echo '=== ncurses AArch64 build complete ==='

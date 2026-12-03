#!/usr/bin/env bash
# Build zlib for OHOS ARM64
set -ex

DEPS_DIR=/opt/deps
WORKDIR=/home/runner/work/ohos-python-builder/ohos-python-builder

if [ -f $DEPS_DIR/lib/libz.so ]; then
    echo "=== zlib already built, skipping ==="
    exit 0
fi

cd $WORKDIR/deps 2>/dev/null || { mkdir -p $WORKDIR/deps && cd $WORKDIR/deps; }

if [ ! -d zlib-1.3.1 ]; then
    curl -fLO https://github.com/madler/zlib/releases/download/v1.3.1/zlib-1.3.1.tar.gz
    tar -zxf zlib-1.3.1.tar.gz
    rm -rf zlib-1.3.1.tar.gz
fi

cd zlib-1.3.1
# [2026-12-03] Explicit cross CC/AR + --host: bare ./configure used host gcc
# -> x64 libz.so -> "ld.lld: error: libz.so is incompatible with aarch64linux"
# when linking python extension modules (run 104-106 diagnostics).
./configure --prefix=$DEPS_DIR --host=aarch64-linux-gnu --build=x86_64-linux-gnu CC="$CC" CXX="$CXX" AR="$AR" RANLIB="$RANLIB" CFLAGS="$CFLAGS" LDFLAGS="$LDFLAGS"
make -j$(nproc)
make install

echo "=== zlib build complete ==="

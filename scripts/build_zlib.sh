#!/usr/bin/env bash
# Build zlib for OHOS ARM64
set -euxo pipefail

DEPS_DIR=/opt/deps
WORKDIR=/home/runner/work/ohos-python-builder/ohos-python-builder
SDK=/opt/ohos-sdk/linux/native

cd "$WORKDIR"
mkdir -p deps
cd deps

if [ ! -d zlib-1.3.1 ]; then
    curl -fLO --retry 3 https://github.com/madler/zlib/releases/download/v1.3.1/zlib-1.3.1.tar.gz
    tar -xzf zlib-1.3.1.tar.gz
    rm -f zlib-1.3.1.tar.gz
fi

cd zlib-1.3.1
CHOST=aarch64-linux-gnu CC=/bin/clang AR="$SDK/llvm/bin/llvm-ar" \
    RANLIB="$SDK/llvm/bin/llvm-ranlib" CFLAGS=-O2 \
    ./configure --prefix="$DEPS_DIR" --libdir="$DEPS_DIR/lib"
make -j"$(nproc)"
make install

header=$(LC_ALL=C "$SDK/llvm/bin/llvm-readelf" -h "$DEPS_DIR/lib/libz.so")
grep -Eq '^[[:space:]]*Machine:[[:space:]]+AArch64[[:space:]]*$' <<< "$header"
echo '=== zlib AArch64 build complete ==='

#!/usr/bin/env bash
# Build OpenSSL for OHOS ARM64
set -ex

DEPS_DIR=/opt/deps
WORKDIR=/home/runner/work/ohos-python-builder/ohos-python-builder
READELF=/opt/ohos-sdk/linux/native/llvm/bin/llvm-readelf

# Never trust an incremental artifact based only on filename: validate both
# libraries before skipping.
valid_openssl() {
    [ -f "$DEPS_DIR/lib/libssl.so" ] || return 1
    [ -f "$DEPS_DIR/lib/libcrypto.so" ] || return 1
    $READELF -h "$DEPS_DIR/lib/libssl.so" 2>/dev/null | grep -qi 'aarch64' || return 1
    $READELF -h "$DEPS_DIR/lib/libcrypto.so" 2>/dev/null | grep -qi 'aarch64' || return 1
}

if valid_openssl; then
    echo "=== OpenSSL aarch64 libraries already built, skipping ==="
    exit 0
fi

echo "=== Removing stale/incompatible OpenSSL libraries ==="
rm -f $DEPS_DIR/lib/libssl.so* $DEPS_DIR/lib/libcrypto.so*

cd $WORKDIR/deps 2>/dev/null || { mkdir -p $WORKDIR/deps && cd $WORKDIR/deps; }

if [ ! -d openssl-3.5.9 ]; then
    curl -fLO https://github.com/openssl/openssl/releases/download/openssl-3.5.9/openssl-3.5.9.tar.gz
    tar -zxf openssl-3.5.9.tar.gz
    rm -rf openssl-3.5.9.tar.gz
fi

cd openssl-3.5.9
# Clean any host-architecture objects/configuration left in the workspace.
make distclean 2>/dev/null || true

./Configure --prefix=$DEPS_DIR --openssldir=/etc/ssl linux-aarch64 \
    no-asm no-tests no-docs no-legacy \
    CC="$CC" CXX="$CXX" AR="$AR" RANLIB="$RANLIB" \
    CFLAGS="$CFLAGS -D__aarch64__" LDFLAGS="$LDFLAGS"

make -j$(nproc)
make install_sw
make install_ssldirs

valid_openssl || {
    echo "ERROR: OpenSSL build did not produce aarch64 libraries"
    $READELF -h $DEPS_DIR/lib/libssl.so 2>/dev/null || true
    exit 1
}

echo "=== OpenSSL aarch64 build complete ==="
ls -la $DEPS_DIR/lib/libssl.so* $DEPS_DIR/lib/libcrypto.so*

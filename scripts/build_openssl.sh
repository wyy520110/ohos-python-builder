#!/usr/bin/env bash
# Build OpenSSL for OHOS ARM64
# Usage: source build_env.sh && bash build_openssl.sh
set -ex

DEPS_DIR=/opt/deps
WORKDIR=/home/runner/work/ohos-python-builder/ohos-python-builder

# Skip if already built
if [ -f $DEPS_DIR/lib/libssl.so ] && [ -f $DEPS_DIR/lib/libcrypto.so ]; then
    echo "=== OpenSSL already built, skipping ==="
    exit 0
fi

cd $WORKDIR/deps 2>/dev/null || { mkdir -p $WORKDIR/deps && cd $WORKDIR/deps; }

if [ ! -d openssl-3.5.9 ]; then
    curl -fLO https://github.com/openssl/openssl/releases/download/openssl-3.5.9/openssl-3.5.9.tar.gz
    tar -zxf openssl-3.5.9.tar.gz
    rm -rf openssl-3.5.9.tar.gz
fi

cd openssl-3.5.9

# [2026-12-03] Cross-compile fix:
#   1. Pass CC/AR/RANLIB/CFLAGS/LDFLAGS explicitly. Previously Configure
#      probed features with the host cc (x64 runner) under the linux-aarch64
#      target, producing config/objects incompatible with aarch64 -> make
#      failed silently (workflow continue-on-error) -> tarball shipped
#      without libssl/_ssl -> sandbox python https completely broken
#      ("unknown url type: https" on device).
#   2. no-asm: aarch64 perl-generated asm (bn/*.pl) is fragile against the
#      OHOS musl sysroot; pure-C builds are slightly slower but reliable.
#   3. no-tests no-docs no-legacy: shrink build surface.
./Configure --prefix=$DEPS_DIR --openssldir=/etc/ssl linux-aarch64 \
    no-asm no-tests no-docs no-legacy \
    CC="$CC" CXX="$CXX" AR="$AR" RANLIB="$RANLIB" \
    CFLAGS="$CFLAGS" LDFLAGS="$LDFLAGS"

# Fix private keyword (C++ mode issue)
sed -i "s/\bprivate\b/priv/g" apps/include/apps.h

# Build and install
make -j$(nproc)
make install_sw
make install_ssldirs

echo "=== OpenSSL build complete ==="
ls -la $DEPS_DIR/lib/libssl.so* $DEPS_DIR/lib/libcrypto.so*

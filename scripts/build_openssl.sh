#!/usr/bin/env bash
# Build OpenSSL for OHOS ARM64
set -euxo pipefail
exec > >(tee /tmp/py-build.log) 2>&1

DEPS_DIR=/opt/deps
SDK=/opt/ohos-sdk/linux/native
AR=$SDK/llvm/bin/llvm-ar
RANLIB=$SDK/llvm/bin/llvm-ranlib
READELF=$SDK/llvm/bin/llvm-readelf

scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
CC=$scratch/ohos-clang
printf '%s\n' '#!/bin/sh' "exec $SDK/llvm/bin/clang --driver-mode=gcc --target=aarch64-linux-ohos --sysroot=$SDK/sysroot"' "$@"' > "$CC"
chmod +x "$CC"
printf '%s\n' '#ifdef __cplusplus' '#error OpenSSL requires the C compiler driver' '#endif' '#ifndef __aarch64__' '#error OpenSSL requires an AArch64 target' '#endif' | "$CC" -fsyntax-only -x c -

valid_openssl() {
    local lib header
    for lib in ssl crypto; do
        [ -f "$DEPS_DIR/lib/lib$lib.so" ] || return 1
        header=$(LC_ALL=C "$READELF" -h "$DEPS_DIR/lib/lib$lib.so") || return 1
        grep -Eq '^[[:space:]]*Machine:[[:space:]]+AArch64[[:space:]]*$' <<< "$header" || return 1
    done
    printf '%s\n' '#include <openssl/ssl.h>' 'int main(void) { SSL_CTX_free(SSL_CTX_new(TLS_client_method())); return 0; }' |
        "$CC" -x c - -o "$scratch/ssl-probe" -I"$DEPS_DIR/include" -L"$DEPS_DIR/lib" -lssl -lcrypto
}

if valid_openssl; then
    echo '=== Reusing link-tested OHOS OpenSSL libraries ==='
    exit 0
fi

rm -f -- "$DEPS_DIR"/lib/libssl.so* "$DEPS_DIR"/lib/libcrypto.so* "$DEPS_DIR"/lib/libssl.a "$DEPS_DIR"/lib/libcrypto.a
version=3.5.9
cd "$scratch"
curl -fLsS --retry 3 -o openssl.tar.gz "https://github.com/openssl/openssl/releases/download/openssl-$version/openssl-$version.tar.gz"
tar -xzf openssl.tar.gz
cd "openssl-$version"

unset CROSS_COMPILE CFLAGS CXXFLAGS CPPFLAGS LDFLAGS LD
./Configure linux-aarch64 --prefix="$DEPS_DIR" --libdir=lib --openssldir=/etc/ssl \
    shared no-asm no-tests no-docs no-legacy \
    CC="$CC" CXX="$SDK/llvm/bin/clang++" AR="$AR" RANLIB="$RANLIB"

make -j"$(nproc)" CC="$CC" AR="$AR" RANLIB="$RANLIB"
make install_sw CC="$CC" AR="$AR" RANLIB="$RANLIB"
valid_openssl
echo '=== OpenSSL OHOS target link check passed ==='

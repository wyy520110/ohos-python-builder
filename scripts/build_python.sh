#!/usr/bin/env bash
# Build CPython 3.14.6 for OHOS ARM64
set -ex

# Tee full build output for failure diagnostics (workflow pushes to diagnostics branch)
exec > >(tee /tmp/py-build.log) 2>&1

DEPS_DIR=/opt/deps
WORKDIR=/home/runner/work/ohos-python-builder/ohos-python-builder
PREFIX=/opt/python-3.14.6-ohos-arm64
BUILD_PYTHON=${BUILD_PYTHON:-$(which python3)}

if [ -f $PREFIX/bin/python3.14 ]; then
    echo "=== Python already built, skipping ==="
    exit 0
fi

cd $WORKDIR/deps 2>/dev/null || { mkdir -p $WORKDIR/deps && cd $WORKDIR/deps; }

if [ ! -d Python-3.14.6 ]; then
    curl -fLO https://www.python.org/ftp/python/3.14.6/Python-3.14.6.tgz
    tar -zxf Python-3.14.6.tgz
    rm -rf Python-3.14.6.tgz
fi

cd Python-3.14.6

# [2026-12-03] Remove lzma/zstd headers+libs BEFORE configure (detection cannot
# find what does not exist).
rm -f $DEPS_DIR/include/lzma.h $DEPS_DIR/include/zstd.h
rm -f $DEPS_DIR/lib/liblzma* $DEPS_DIR/lib/libzstd*
echo "=== lzma/zstd removed from deps ==="

# Force aarch64-linux-musl platform triplet (reuse musl pip packages)
sed -i 's|PLATFORM_TRIPLET="${PLATFORM_TRIPLET#PLATFORM_TRIPLET=}"|PLATFORM_TRIPLET="aarch64-linux-musl"|g' configure
sed -i 's|MULTIARCH=$($CC --print-multiarch 2>/dev/null)|MULTIARCH="aarch64-linux-musl"|g' configure
sed -i '/def get_platform():/a\    return "linux-aarch64"' Lib/sysconfig/__init__.py
sed -i '/def system():/a\    return "Linux"' Lib/platform.py
echo "PLATFORM_TRIPLET=aarch64-linux-musl" > Misc/platform_triplet.c

# Configure with cross-compiling support
# [2026-12-03] -I$DEPS_DIR/include in CFLAGS (configure drops CPPFLAGS from module rules)
./configure \
    --build=x86_64-linux-gnu \
    --host=aarch64-linux-gnu \
    --prefix=$PREFIX \
    --with-openssl=$DEPS_DIR \
    --disable-ipv6 \
    --with-readline=readline \
    --with-dbmliborder=gdbm \
    --enable-shared \
    --with-build-python=$BUILD_PYTHON \
    ac_cv_file__dev_ptmx=yes \
    ac_cv_file__dev_ptc=no \
    ac_cv_buggy_getaddrinfo=no \
    LDFLAGS="-L$DEPS_DIR/lib -Wl,-rpath,'\$\$ORIGIN/../lib' -Wl,-rpath,'\$\$ORIGIN/../../../lib'" \
    CC=/bin/clang \
    CXX=/bin/clang++ \
    AR=/bin/llvm-ar \
    RANLIB=/bin/llvm-ranlib \
    LD=/bin/ld.lld \
    CFLAGS="$CFLAGS -DNO_GETTEXT -I$DEPS_DIR/include"

echo "=== configure openssl detection ==="
grep -E "openssl|ssl" config.log | head -30 || true

# Patch _localemodule.c: provide gettext stubs (libintl not available)
cat > /tmp/gettext_stubs.h << 'EOF'
#ifndef GETTEXT_STUBS_H
#define GETTEXT_STUBS_H
static inline char *textdomain(const char *d) { return (char*)d; }
static inline char *bindtextdomain(const char *d, const char *dir) { return (char*)dir; }
static inline char *gettext(const char *s) { return (char*)s; }
static inline char *dgettext(const char *d, const char *s) { return (char*)s; }
static inline char *dcgettext(const char *d, const char *s, int c) { return (char*)s; }
static inline char *ngettext(const char *s, const char *p, unsigned long n) { return (char*)(n==1?s:p); }
static inline char *dngettext(const char *d, const char *s, const char *p, unsigned long n) { return (char*)(n==1?s:p); }
static inline char *bind_textdomain_codeset(const char *d, const char *c) { return (char*)c; }
#endif
EOF
sed -i '1i\#include "/tmp/gettext_stubs.h"' Modules/_localemodule.c

# Fix ffi: find ffi.h (libffi installs to libdir/include)
FFI_INC=$(find $DEPS_DIR -name "ffi.h" -printf "%h\n" 2>/dev/null | head -1)
if [ -n "$FFI_INC" ]; then
    echo "=== Found ffi.h in $FFI_INC, creating symlink ==="
    ln -sf $FFI_INC/ffi.h ./Include/ffi.h
    ln -sf $FFI_INC/ffitarget.h ./Include/ffitarget.h 2>/dev/null || true
else
    echo "=== ffi.h not found, disabling _ctypes module ==="
    sed -i 's|_ctypes|##_ctypes|g' Modules/Setup.stdlib 2>/dev/null || true
    sed -i '/_ctypes/d' Makefile 2>/dev/null || true
fi

# Disable checksharedmods (fails in cross compile)
sed -i 's/checksharedmods:/checksharedmods_disabled:/' Makefile

# [2026-12-03] Remove _lzma/_zstd targets from the Makefile AFTER configure.
# Python 3.14 hardcodes these module targets in the generated Makefile (they
# are NOT gated by configure detection - runs 113-115 proved every disable
# path wrong). Deleting the recipes is the only reliable removal.
sed -i '/_lzmamodule/d; /Modules/_lzma\.cpython/d' Makefile
sed -i '/_zstdmodule/d; /Modules/_zstd\.cpython/d' Makefile 2>/dev/null || true
echo "=== _lzma/_zstd Makefile targets removed ==="

make -j$(nproc)
make install

# Copy dependency libs
cp /opt/deps/lib/*.so* $PREFIX/lib/ 2>/dev/null || true

echo "=== Python build complete ==="
echo "=== _ssl/_hashlib modules ==="
ls -la $PREFIX/lib/python3.14/lib-dynload/_ssl* $PREFIX/lib/python3.14/lib-dynload/_hashlib* 2>/dev/null || echo "WARNING: _ssl/_hashlib missing"

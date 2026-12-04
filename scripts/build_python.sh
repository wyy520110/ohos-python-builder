#!/usr/bin/env bash
# Build CPython 3.14.6 for OHOS ARM64
set -ex
exec > >(tee /tmp/py-build.log) 2>&1

DEPS_DIR=/opt/deps
WORKDIR=/home/runner/work/ohos-python-builder/ohos-python-builder
PREFIX=/opt/python-3.14.6-ohos-arm64
BUILD_PYTHON=${BUILD_PYTHON:-$(which python3)}
READELF=/opt/ohos-sdk/linux/native/llvm/bin/llvm-readelf

if [ -f $PREFIX/bin/python3.14 ] && [ -f $PREFIX/lib/python3.14/site-packages/pip/__main__.py ] &&
    compgen -G "$PREFIX/lib/python3.14/lib-dynload/_ssl*.so" >/dev/null &&
    compgen -G "$PREFIX/lib/python3.14/lib-dynload/_hashlib*.so" >/dev/null; then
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

FFI_INC=$(find $DEPS_DIR -name "ffi.h" -printf "%h\n" 2>/dev/null | head -1)
{
    if [ -z "$FFI_INC" ]; then
        printf '%s\n' '*disabled*' _ctypes _ctypes_test
    fi
} > Modules/Setup.local
if [ -n "$FFI_INC" ]; then
    ln -sf "$FFI_INC/ffi.h" ./Include/ffi.h
    ln -sf "$FFI_INC/ffitarget.h" ./Include/ffitarget.h
fi

sed -i 's|PLATFORM_TRIPLET="${PLATFORM_TRIPLET#PLATFORM_TRIPLET=}"|PLATFORM_TRIPLET="aarch64-linux-musl"|g' configure
sed -i 's|MULTIARCH=$($CC --print-multiarch 2>/dev/null)|MULTIARCH="aarch64-linux-musl"|g' configure
sed -i '/def get_platform():/a\    return "linux-aarch64"' Lib/sysconfig/__init__.py
sed -i '/def system():/a\    return "Linux"' Lib/platform.py
echo "PLATFORM_TRIPLET=aarch64-linux-musl" > Misc/platform_triplet.c

./configure \
    --build=x86_64-linux-gnu \
    --host=aarch64-linux-gnu \
    --prefix=$PREFIX \
    --with-openssl=$DEPS_DIR \
    --without-ensurepip \
    --disable-ipv6 \
    --with-readline=readline \
    --with-dbmliborder=gdbm \
    --enable-shared \
    --with-build-python=$BUILD_PYTHON \
    ac_cv_file__dev_ptmx=yes \
    ac_cv_file__dev_ptc=no \
    ac_cv_buggy_getaddrinfo=no \
    ac_cv_header_linux_can_h=no \
    ac_cv_header_linux_can_bcm_h=no \
    ac_cv_header_linux_can_j1939_h=no \
    ac_cv_header_linux_can_raw_h=no \
    ac_cv_header_netcan_can_h=no \
    ac_cv_header_linux_netfilter_ipv4_h=no \
    ac_cv_can_raw_fd_frames=no \
    ac_cv_can_raw_join_filters=no \
    LDFLAGS="-L$DEPS_DIR/lib -Wl,-rpath,'\$\$ORIGIN/../lib' -Wl,-rpath,'\$\$ORIGIN/../../../lib'" \
    CC=/bin/clang \
    CXX=/bin/clang++ \
    AR=/bin/llvm-ar \
    RANLIB=/bin/llvm-ranlib \
    LD=/bin/ld.lld \
    CFLAGS="-DNO_GETTEXT -I$DEPS_DIR/include"

for mod in ssl hashlib; do
    if ! grep -qx "py_cv_module__${mod}=yes" config.log; then
        grep -Ei 'ssl|crypto|error:' config.log | tail -60 || true
        echo "ERROR: required Python extension _$mod was not enabled" >&2
        exit 1
    fi
done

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

sed -i 's/checksharedmods:/checksharedmods_disabled:/' Makefile.pre
sed -i 's/checksharedmods:/checksharedmods_disabled:/' Makefile
make -j$(nproc)
make install

# 只拷贝 AArch64 的依赖库，跳过任何宿主架构残留
cp /opt/deps/lib/*.so* $PREFIX/lib/ 2>/dev/null || true
for f in $PREFIX/lib/*.so*; do
    [ -f "$f" ] || continue
    if ! LC_ALL=C $READELF -h "$f" 2>/dev/null | grep -Eq '^[[:space:]]*Machine:[[:space:]]+AArch64[[:space:]]*$'; then
        if LC_ALL=C $READELF -h "$f" >/dev/null 2>&1; then
            echo "=== removing non-AArch64 lib from package: $f ==="
            rm -f "$f"
        fi
    fi
done

pip_wheels=("$PWD"/Lib/ensurepip/_bundled/pip-*-py3-none-any.whl)
[ "${#pip_wheels[@]}" -eq 1 ] && [ -f "${pip_wheels[0]}" ] || { echo 'ERROR: expected one bundled pip wheel' >&2; exit 1; }
"$BUILD_PYTHON" -I - "${pip_wheels[0]}" "$PREFIX/lib/python3.14/site-packages" << 'PY'
import runpy
import sys

wheel, target = sys.argv[1:]
sys.path.insert(0, wheel)
sys.argv = ['pip', '--isolated', 'install', '--no-index', '--no-deps',
            '--ignore-installed', '--no-compile', '--target', target, wheel]
runpy.run_module('pip', run_name='__main__', alter_sys=True)
PY
test -f "$PREFIX/lib/python3.14/site-packages/pip/__main__.py"
ls -la $PREFIX/lib/python3.14/lib-dynload/_ssl*.so
ls -la $PREFIX/lib/python3.14/lib-dynload/_hashlib*.so
echo "=== Python build complete ==="

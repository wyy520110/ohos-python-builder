#!/usr/bin/env bash
# Post-process: sign binaries and package
set -ex

PREFIX=/opt/python-3.14.6-ohos-arm64
WORKDIR=/home/runner/work/ohos-python-builder/ohos-python-builder
SIGN_TOOL=/opt/ohos-sdk/linux/toolchains/lib/binary-sign-tool
READELF=/opt/ohos-sdk/linux/native/llvm/bin/llvm-readelf

cd $PREFIX

# 全包校验：任何 ELF 都必须是 AArch64，防止宿主架构库混入产物
bad_elfs=0
while IFS= read -r -d '' f; do
    if [ "$(head -c 4 "$f" 2>/dev/null)" = $'\x7fELF' ]; then
        if ! LC_ALL=C "$READELF" -h "$f" 2>/dev/null | grep -Eq '^[[:space:]]*Machine:[[:space:]]+AArch64[[:space:]]*$'; then
            echo "ERROR: non-AArch64 ELF in package: $f"
            bad_elfs=$((bad_elfs+1))
        fi
    fi
done < <(find . -type f -print0)
if [ "$bad_elfs" -gt 0 ]; then
    echo "ERROR: $bad_elfs non-AArch64 ELF files found, refusing to package" >&2
    exit 1
fi

# Sign all ELF files
find . -type f -exec sh -c '
    file -b "$1" | grep -iqE "elf|sharedlib|ELF|shared object" && {
        echo "Signing $1"
        ORIG_PERM=$(stat -c %a "$1")
        '"$SIGN_TOOL"' sign -inFile "$1" -outFile "$1" -selfSign 1
        chmod "$ORIG_PERM" "$1"
    }
' _ {} \;

# Fix pip3/pydoc3 to be portable
cd $PREFIX/bin
printf '#!/bin/sh\nexec "$(dirname "$(readlink -f "$0")")"/python3.14 -m pip "$@"\n' > pip3
printf '#!/bin/sh\nexec "$(dirname "$(readlink -f "$0")")"/python3.14 -m pip "$@"\n' > pip3.14
printf '#!/bin/sh\nexec "$(dirname "$(readlink -f "$0")")"/python3.14 -m pydoc "$@"\n' > pydoc3.14

# Remove idle (no GUI)
rm -f idle3* 2>/dev/null || true

# Copy terminfo
cp -r $PREFIX/share/terminfo $PREFIX/lib/ 2>/dev/null || true

# Package
cd /opt
tar -zcf $WORKDIR/python-3.14.6-ohos-arm64.tar.gz python-3.14.6-ohos-arm64
sync

echo "=== Package complete ==="
ls -lh $WORKDIR/python-3.14.6-ohos-arm64.tar.gz

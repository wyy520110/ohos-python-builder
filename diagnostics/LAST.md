# Python build failure diagnostics (run 122)

Run: https://github.com/wyy520110/ohos-python-builder/actions/runs/47247114779
Commit: d3e037df2edb394a8c6e08d467306d85258402ce

## py-build.log tail (250 lines)
```
/usr/bin/install -c -m 644 ./Include/internal/pycore_interpolation.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_intrinsics.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_jit.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_list.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_llist.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_lock.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_long.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_magic_number.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_memoryobject.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_mimalloc.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_modsupport.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_moduleobject.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_namespace.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_object.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_object_alloc.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_object_deferred.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_object_stack.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_object_state.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_obmalloc.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_obmalloc_init.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_opcode_metadata.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_opcode_utils.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_optimizer.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_parking_lot.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_parser.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pathconfig.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pyarena.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pyatomic_ft_wrappers.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pybuffer.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pyerrors.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pyhash.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pylifecycle.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pymath.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pymem.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pymem_init.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pystate.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pystats.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pythonrun.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_pythread.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_qsbr.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_range.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_runtime.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_runtime_init.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_runtime_init_generated.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_runtime_structs.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_semaphore.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_setobject.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_signal.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_sliceobject.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_stackref.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_stats.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_strhex.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_structs.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_structseq.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_symtable.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_sysmodule.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_template.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_time.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_token.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_traceback.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_tracemalloc.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_tstate.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_tuple.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_typedefs.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_typeobject.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_typevarobject.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_ucnhash.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_unicodeobject.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_unicodeobject_generated.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_unionobject.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_uniqueid.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_uop_ids.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_uop_metadata.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_warnings.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/pycore_weakref.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal
/usr/bin/install -c -m 644 ./Include/internal/mimalloc/mimalloc.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal/mimalloc/mimalloc.h
/usr/bin/install -c -m 644 ./Include/internal/mimalloc/mimalloc/atomic.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal/mimalloc/mimalloc
/usr/bin/install -c -m 644 ./Include/internal/mimalloc/mimalloc/internal.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal/mimalloc/mimalloc
/usr/bin/install -c -m 644 ./Include/internal/mimalloc/mimalloc/prim.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal/mimalloc/mimalloc
/usr/bin/install -c -m 644 ./Include/internal/mimalloc/mimalloc/track.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal/mimalloc/mimalloc
/usr/bin/install -c -m 644 ./Include/internal/mimalloc/mimalloc/types.h /opt/python-3.14.6-ohos-arm64/include/python3.14/internal/mimalloc/mimalloc
echo /usr/bin/install -c -m 644 pyconfig.h /opt/python-3.14.6-ohos-arm64/include/python3.14/pyconfig.h
/usr/bin/install -c -m 644 pyconfig.h /opt/python-3.14.6-ohos-arm64/include/python3.14/pyconfig.h
/usr/bin/install -c -m 644 pyconfig.h /opt/python-3.14.6-ohos-arm64/include/python3.14/pyconfig.h
Creating directory /opt/python-3.14.6-ohos-arm64/lib/python3.14/config-3.14-aarch64-linux-musl
Creating directory /opt/python-3.14.6-ohos-arm64/lib/pkgconfig
/usr/bin/install -c -m 644 Modules/config.c /opt/python-3.14.6-ohos-arm64/lib/python3.14/config-3.14-aarch64-linux-musl/config.c
/usr/bin/install -c -m 644 ./Modules/config.c.in /opt/python-3.14.6-ohos-arm64/lib/python3.14/config-3.14-aarch64-linux-musl/config.c.in
/usr/bin/install -c -m 644 Makefile /opt/python-3.14.6-ohos-arm64/lib/python3.14/config-3.14-aarch64-linux-musl/Makefile
/usr/bin/install -c -m 644 ./Modules/Setup /opt/python-3.14.6-ohos-arm64/lib/python3.14/config-3.14-aarch64-linux-musl/Setup
/usr/bin/install -c -m 644 Modules/Setup.bootstrap /opt/python-3.14.6-ohos-arm64/lib/python3.14/config-3.14-aarch64-linux-musl/Setup.bootstrap
/usr/bin/install -c -m 644 Modules/Setup.stdlib /opt/python-3.14.6-ohos-arm64/lib/python3.14/config-3.14-aarch64-linux-musl/Setup.stdlib
/usr/bin/install -c -m 644 Modules/Setup.local /opt/python-3.14.6-ohos-arm64/lib/python3.14/config-3.14-aarch64-linux-musl/Setup.local
/usr/bin/install -c -m 644 Misc/python.pc /opt/python-3.14.6-ohos-arm64/lib/pkgconfig/python-3.14.pc
/usr/bin/install -c -m 644 Misc/python-embed.pc /opt/python-3.14.6-ohos-arm64/lib/pkgconfig/python-3.14-embed.pc
/usr/bin/install -c ./Modules/makesetup /opt/python-3.14.6-ohos-arm64/lib/python3.14/config-3.14-aarch64-linux-musl/makesetup
/usr/bin/install -c ./install-sh /opt/python-3.14.6-ohos-arm64/lib/python3.14/config-3.14-aarch64-linux-musl/install-sh
/usr/bin/install -c python-config.py /opt/python-3.14.6-ohos-arm64/lib/python3.14/config-3.14-aarch64-linux-musl/python-config.py
/usr/bin/install -c python-config /opt/python-3.14.6-ohos-arm64/bin/python3.14-config
/usr/bin/install -c build/scripts-3.14/idle3.14 /opt/python-3.14.6-ohos-arm64/bin/idle3.14
/usr/bin/install -c build/scripts-3.14/pydoc3.14 /opt/python-3.14.6-ohos-arm64/bin/pydoc3.14
Creating directory /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload
/usr/bin/install -c -m 755 Modules/array.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/array.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_asyncio.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_asyncio.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_bisect.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_bisect.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_csv.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_csv.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_heapq.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_heapq.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_json.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_json.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_lsprof.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_lsprof.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_pickle.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_pickle.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_queue.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_queue.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_random.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_random.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_remote_debugging.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_remote_debugging.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_struct.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_struct.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_interpreters.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_interpreters.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_interpchannels.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_interpchannels.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_interpqueues.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_interpqueues.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_zoneinfo.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_zoneinfo.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/math.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/math.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/cmath.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/cmath.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_statistics.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_statistics.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_decimal.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_decimal.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/binascii.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/binascii.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_bz2.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_bz2.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/zlib.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/zlib.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_md5.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_md5.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_sha1.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_sha1.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_sha2.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_sha2.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_sha3.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_sha3.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_blake2.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_blake2.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_hmac.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_hmac.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/pyexpat.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/pyexpat.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_elementtree.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_elementtree.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_codecs_cn.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_codecs_cn.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_codecs_hk.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_codecs_hk.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_codecs_iso2022.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_codecs_iso2022.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_codecs_jp.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_codecs_jp.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_codecs_kr.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_codecs_kr.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_codecs_tw.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_codecs_tw.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_multibytecodec.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_multibytecodec.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/unicodedata.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/unicodedata.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/fcntl.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/fcntl.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/grp.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/grp.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/mmap.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/mmap.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_posixsubprocess.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_posixsubprocess.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/resource.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/resource.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/select.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/select.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_socket.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_socket.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/syslog.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/syslog.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/termios.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/termios.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_posixshmem.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_posixshmem.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_multiprocessing.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_multiprocessing.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_ssl.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_ssl.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_hashlib.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_hashlib.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/xxsubtype.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/xxsubtype.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_xxtestfuzz.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_xxtestfuzz.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_testbuffer.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_testbuffer.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_testinternalcapi.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_testinternalcapi.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_testcapi.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_testcapi.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_testlimitedcapi.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_testlimitedcapi.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_testclinic.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_testclinic.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_testclinic_limited.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_testclinic_limited.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_testimportmultiple.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_testimportmultiple.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_testmultiphase.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_testmultiphase.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/_testsinglephase.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/_testsinglephase.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/xxlimited.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/xxlimited.cpython-314-aarch64-linux-musl.so
/usr/bin/install -c -m 755 Modules/xxlimited_35.cpython-314-aarch64-linux-musl.so /opt/python-3.14.6-ohos-arm64/lib/python3.14/lib-dynload/xxlimited_35.cpython-314-aarch64-linux-musl.so
Creating directory /opt/python-3.14.6-ohos-arm64/share/man
Creating directory /opt/python-3.14.6-ohos-arm64/share/man/man1
/usr/bin/install -c -m 644 ./Misc/python.man \
	/opt/python-3.14.6-ohos-arm64/share/man/man1/python3.14.1
if test ! -d /opt/python-3.14.6-ohos-arm64/lib/pkgconfig; then \
	echo "Creating directory /opt/python-3.14.6-ohos-arm64/lib/pkgconfig"; \
	/usr/bin/install -c -d -m 755 /opt/python-3.14.6-ohos-arm64/lib/pkgconfig; \
fi
if test -f /opt/python-3.14.6-ohos-arm64/bin/python3 -o -h /opt/python-3.14.6-ohos-arm64/bin/python3; \
then rm -f /opt/python-3.14.6-ohos-arm64/bin/python3; \
else true; \
fi
(cd /opt/python-3.14.6-ohos-arm64/bin; ln -s python3.14 python3)
if test "3.14" != "3.14"; then \
	rm -f /opt/python-3.14.6-ohos-arm64/bin/python3.14-config; \
	(cd /opt/python-3.14.6-ohos-arm64/bin; ln -s python3.14-config python3.14-config); \
	rm -f /opt/python-3.14.6-ohos-arm64/lib/pkgconfig/python-3.14.pc; \
	(cd /opt/python-3.14.6-ohos-arm64/lib/pkgconfig; ln -s python-3.14.pc python-3.14.pc); \
	rm -f /opt/python-3.14.6-ohos-arm64/lib/pkgconfig/python-3.14-embed.pc; \
	(cd /opt/python-3.14.6-ohos-arm64/lib/pkgconfig; ln -s python-3.14-embed.pc python-3.14-embed.pc); \
fi
rm -f /opt/python-3.14.6-ohos-arm64/bin/python3-config
(cd /opt/python-3.14.6-ohos-arm64/bin; ln -s python3.14-config python3-config)
rm -f /opt/python-3.14.6-ohos-arm64/lib/pkgconfig/python3.pc
(cd /opt/python-3.14.6-ohos-arm64/lib/pkgconfig; ln -s python-3.14.pc python3.pc)
rm -f /opt/python-3.14.6-ohos-arm64/lib/pkgconfig/python3-embed.pc
(cd /opt/python-3.14.6-ohos-arm64/lib/pkgconfig; ln -s python-3.14-embed.pc python3-embed.pc)
rm -f /opt/python-3.14.6-ohos-arm64/bin/idle3
(cd /opt/python-3.14.6-ohos-arm64/bin; ln -s idle3.14 idle3)
rm -f /opt/python-3.14.6-ohos-arm64/bin/pydoc3
(cd /opt/python-3.14.6-ohos-arm64/bin; ln -s pydoc3.14 pydoc3)
if test "x" != "x" ; then \
	rm -f /opt/python-3.14.6-ohos-arm64/bin/python3-32; \
	(cd /opt/python-3.14.6-ohos-arm64/bin; ln -s python3.14-32 python3-32) \
fi
if test "x" != "x" ; then \
	rm -f /opt/python-3.14.6-ohos-arm64/bin/python3-intel64; \
	(cd /opt/python-3.14.6-ohos-arm64/bin; ln -s python3.14-intel64 python3-intel64) \
fi
rm -f /opt/python-3.14.6-ohos-arm64/share/man/man1/python3.1
(cd /opt/python-3.14.6-ohos-arm64/share/man/man1; ln -s python3.14.1 python3.1)
if test "xupgrade" != "xno"  ; then \
	case upgrade in \
		upgrade) ensurepip="--upgrade" ;; \
		install|*) ensurepip="" ;; \
	esac; \
	 _PYTHON_PROJECT_BASE=/home/runner/work/ohos-python-builder/ohos-python-builder/deps/Python-3.14.6 _PYTHON_HOST_PLATFORM=linux-aarch64 PYTHONPATH=./Lib _PYTHON_SYSCONFIGDATA_NAME=_sysconfigdata__linux_aarch64-linux-musl _PYTHON_SYSCONFIGDATA_PATH=/home/runner/work/ohos-python-builder/ohos-python-builder/deps/Python-3.14.6/build/lib.linux-aarch64-3.14 /usr/bin/python3 -m ensurepip \
		$ensurepip --root=/ ; \
fi
Looking in links: /tmp/tmpzhepwneq
Requirement already satisfied: pip in /usr/lib/python3/dist-packages (25.1.1)
Processing /tmp/tmpzhepwneq/pip-26.1.2-py3-none-any.whl
Installing collected packages: pip
  Attempting uninstall: pip
    Found existing installation: pip 25.1.1
error: uninstall-no-record-file

× Cannot uninstall pip 25.1.1
╰─> The package's contents are unknown: no RECORD file was found for pip.

hint: The package was installed by debian. You should check if it can uninstall the package.
Traceback (most recent call last):
  File "<frozen runpy>", line 198, in _run_module_as_main
  File "<frozen runpy>", line 88, in _run_code
  File "/home/runner/work/ohos-python-builder/ohos-python-builder/deps/Python-3.14.6/Lib/ensurepip/__main__.py", line 5, in <module>
    sys.exit(ensurepip._main())
             ~~~~~~~~~~~~~~~^^
  File "/home/runner/work/ohos-python-builder/ohos-python-builder/deps/Python-3.14.6/Lib/ensurepip/__init__.py", line 258, in _main
    return _bootstrap(
        root=args.root,
    ...<4 lines>...
        default_pip=args.default_pip,
    )
  File "/home/runner/work/ohos-python-builder/ohos-python-builder/deps/Python-3.14.6/Lib/ensurepip/__init__.py", line 173, in _bootstrap
    return _run_pip([*args, "pip"], [os.fsdecode(tmp_wheel_path)])
  File "/home/runner/work/ohos-python-builder/ohos-python-builder/deps/Python-3.14.6/Lib/ensurepip/__init__.py", line 88, in _run_pip
    return subprocess.run(cmd, check=True).returncode
           ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/home/runner/work/ohos-python-builder/ohos-python-builder/deps/Python-3.14.6/Lib/subprocess.py", line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/usr/bin/python3', '-W', 'ignore::DeprecationWarning', '-c', '\nimport runpy\nimport sys\nsys.path = [\'/tmp/tmpzhepwneq/pip-26.1.2-py3-none-any.whl\'] + sys.path\nsys.argv[1:] = [\'install\', \'--no-cache-dir\', \'--no-index\', \'--find-links\', \'/tmp/tmpzhepwneq\', \'--root\', \'/\', \'--upgrade\', \'pip\']\nrunpy.run_module("pip", run_name="__main__", alter_sys=True)\n']' returned non-zero exit status 1.
make: *** [Makefile:2514: install] Error 1
```

## config.log tail (80 lines)
```
#define HAVE_KILL 1
#define HAVE_LSTAT 1
#define HAVE_PSELECT 1
#define HAVE_READLINK 1
#define HAVE_SELECT 1
#define HAVE_SETITIMER 1
#define HAVE_FNMATCH 1
#define HAVE_MEMMOVE 1
#define HAVE_PUTENV 1
#define HAVE_SETENV 1
#define HAVE_SETLOCALE 1
#define HAVE_STRCASECMP 1
#define HAVE_STRPBRK 1
#define HAVE_SYSCONF 1
#define HAVE_TCGETATTR 1
#define HAVE_VSNPRINTF 1
#define HAVE_ISASCII 1
#define HAVE_ISXDIGIT 1
#define HAVE_GETPWENT 1
#define HAVE_GETPWNAM 1
#define HAVE_GETPWUID 1
#define HAVE_CHOWN 1
#define HAVE_STRCOLL 1
#define HAVE_FCNTL_H 1
#define HAVE_UNISTD_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STDARG_H 1
#define HAVE_STDBOOL_H 1
#define HAVE_STRING_H 1
#define HAVE_STRINGS_H 1
#define HAVE_LIMITS_H 1
#define HAVE_LOCALE_H 1
#define HAVE_PWD_H 1
#define HAVE_MEMORY_H 1
#define HAVE_TERMCAP_H 1
#define HAVE_TERMIOS_H 1
#define HAVE_SYS_IOCTL_H 1
#define HAVE_SYS_SELECT_H 1
#define HAVE_SYS_TIME_H 1
#define HAVE_SYS_FILE_H 1
#define HAVE_POSIX_SIGNALS 1
#define HAVE_POSIX_SIGSETJMP 1
#define HAVE_LSTAT 1
#define HAVE_GETPW_DECLS 1
#define GWINSZ_IN_SYS_IOCTL 1
#define HAVE_INTTYPES_H 1
#define FIONREAD_IN_SYS_IOCTL 1
#define STRUCT_WINSIZE_IN_SYS_IOCTL 1
#define HAVE_STRUCT_DIRENT_D_INO 1
#define HAVE_STRUCT_DIRENT_D_FILENO 1
#define HAVE_TIMEVAL 1
#define HAVE_DECL_AUDIT_USER_TTY 1
#define HAVE_NL_LANGINFO 1
#define HAVE_LANGINFO_CODESET 1
#define HAVE_WCTYPE_H 1
#define HAVE_WCHAR_H 1
#define HAVE_LANGINFO_H 1
#define HAVE_MBRLEN 1
#define HAVE_MBSNRTOWCS 1
#define HAVE_MBSRTOWCS 1
#define HAVE_WCRTOMB 1
#define HAVE_WCSCOLL 1
#define HAVE_WCSDUP 1
#define HAVE_WCWIDTH 1
#define HAVE_WCTYPE 1
#define HAVE_WCSNRTOMBS 1
#define HAVE_WCSWIDTH 1
#define HAVE_MBRTOWC 1
#define HAVE_MBSTATE_T 1
#define HAVE_ISWLOWER 1
#define HAVE_ISWUPPER 1
#define HAVE_TOWLOWER 1
#define HAVE_TOWUPPER 1
#define HAVE_ISWCTYPE 1
#define HAVE_WCHAR_T 1
#define HAVE_WCTYPE_T 1
#define HAVE_WINT_T 1
#define SIZEOF_WCHAR_T 4

configure: exit 0
#define HAVE_SRANDOM 1
#define HAVE_STATX 1
#define HAVE_STRNDUP 1
#define HAVE_STRNLEN 1
#define HAVE_STRTOD_L 1
#define HAVE_SYSCONF 1
#define HAVE_SYSINFO 1
#define HAVE_TIMEGM 1
#define HAVE_USLEEP 1
#define HAVE_USELOCALE 1
#define HAVE_UTIMENSAT 1
#define HAVE_VWARNX 1
#define HAVE_WARN 1
#define HAVE_WARNX 1
#define HAVE_FSEEKO 1
#define HAVE_FUTIMENS 1
#define HAVE_GETUSERSHELL 1
#define HAVE_INOTIFY_INIT1 1
#define HAVE_IOPERM 1
#define HAVE_IOPL 1
#define HAVE_OPENAT 1
#define HAVE_FSTATAT 1
#define HAVE_UNLINKAT 1
#define HAVE_OPEN_MEMSTREAM 1
#define HAVE_REBOOT 1
#define HAVE_UPDWTMPX 1
#define HAVE_UPDWTMPX 1
#define HAVE_MOUNTFD_API 1
#define HAVE_STATMOUNT_API 1
#define HAVE_ISNAN 1
#define HAVE_CLOCK_GETTIME 1
#define HAVE_TIMER_CREATE 1
#define HAVE_LIBPTHREAD 1
#define HAVE_DIRFD 1
#define HAVE_PROGRAM_INVOCATION_SHORT_NAME 1
#define HAVE___PROGNAME 1
#define HAVE_OPAL_GET_STATUS 1
#define HAVE_TLS 1
#define HAVE_LIBUTIL 1
#define HAVE_PTY 1
#define HAVE_LOFF_T 1
#define HAVE_WIDECHAR 1
#define HAVE_CPU_SET_T 1
#define HAVE_SIGHANDLER_T 1
#define HAVE_SIGSET_T 1
#define HAVE_DECL_CPU_ALLOC 1
#define HAVE_CRYPT_H 1
#define HAVE_NCURSESW_NCURSES_H 1
#define HAVE_NCURSESW_TERM_H 1
#define HAVE_LIBNCURSESW 1
#define HAVE_USE_DEFAULT_COLORS 1
#define HAVE_RESIZETERM 1
#define HAVE_LIBTINFO 1
#define HAVE_LIBUUID 1
#define LIBLASTLOG2_VERSION "2.41.3"
#define LIBBLKID_VERSION "2.41.3"
#define LIBBLKID_DATE "15-Dec-2025"
#define LIBMOUNT_VERSION "2.41.3"
#define LIBSMARTCOLS_VERSION "2.41.3"
#define LIBFDISK_VERSION "2.41.3"
#define HAVE_UNSHARE 1
#define HAVE_SETNS 1
#define AGETTY_RELOAD 1
#define USE_PLYMOUTH_SUPPORT 1
#define USE_HWCLOCK_GPLv3_DATETIME 1
#define HAVE_SWAPON 1
#define HAVE_SWAPOFF 1
#define MULTIARCHTRIPLET "x86_64-linux-gnu"
#define HAVE_SHM_OPEN 1
#define HAVE_SEM_CLOSE 1
#define CHFN_CHSH_PASSWORD 1
#define ONLY_LISTED_SHELLS 1
#define HAVE_BTRFS_SUPPORT 1
#define PG_BELL 1
#define FS_SEARCH_PATH "/sbin:/sbin/fs.d:/sbin/fs"
#define USE_TTY_GROUP 1
#define USE_COLORS_BY_DEFAULT 1
#define CONFIG_ADJTIME_PATH "/etc/adjtime"

configure: exit 0
#define HAVE_MF_HC3 1
#define HAVE_MF_HC4 1
#define HAVE_MF_BT2 1
#define HAVE_MF_BT3 1
#define HAVE_MF_BT4 1
#define HAVE_CHECK_CRC32 1
#define HAVE_CHECK_CRC64 1
#define HAVE_CHECK_SHA256 1
#define HAVE_LZIP_DECODER 1
#define ASSUME_RAM 128
#define PACKAGE "xz"
#define VERSION "5.8.1"
#define HAVE_STDIO_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRING_H 1
#define HAVE_INTTYPES_H 1
#define HAVE_STDINT_H 1
#define HAVE_STRINGS_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_UNISTD_H 1
#define HAVE_WCHAR_H 1
#define HAVE_SYS_CDEFS_H 1
#define STDC_HEADERS 1
#define _ALL_SOURCE 1
#define _DARWIN_C_SOURCE 1
#define _GNU_SOURCE 1
#define _HPUX_ALT_XOPEN_SOCKET_API 1
#define _NETBSD_SOURCE 1
#define _OPENBSD_SOURCE 1
#define _POSIX_PTHREAD_SEMANTICS 1
#define __STDC_WANT_IEC_60559_ATTRIBS_EXT__ 1
#define __STDC_WANT_IEC_60559_BFP_EXT__ 1
#define __STDC_WANT_IEC_60559_DFP_EXT__ 1
#define __STDC_WANT_IEC_60559_EXT__ 1
#define __STDC_WANT_IEC_60559_FUNCS_EXT__ 1
#define __STDC_WANT_IEC_60559_TYPES_EXT__ 1
#define __STDC_WANT_LIB_EXT2__ 1
#define __STDC_WANT_MATH_SPEC_FUNCS__ 1
#define _TANDEM_SOURCE 1
#define __EXTENSIONS__ 1
#define HAVE_PTHREAD_PRIO_INHERIT 1
#define MYTHREAD_POSIX 1
#define HAVE_PTHREAD_CONDATTR_SETCLOCK 1
#define HAVE_DLFCN_H 1
#define LT_OBJDIR ".libs/"
#define HAVE_SYMBOL_VERSIONS_LINUX 2
#define ENABLE_NLS 1
#define HAVE_GETTEXT 1
#define HAVE_DCGETTEXT 1
#define HAVE_IMMINTRIN_H 1
#define HAVE_CPUID_H 1
#define HAVE__BOOL 1
#define HAVE_STDBOOL_H 1
#define HAVE_UINTPTR_T 1
#define SIZEOF_SIZE_T 8
#define HAVE_STRUCT_STAT_ST_ATIM_TV_NSEC 1
#define HAVE_FUNC_ATTRIBUTE_CONSTRUCTOR 1
#define HAVE_GETOPT_H 1
#define HAVE_GETOPT_LONG 1
#define HAVE_CLOCK_GETTIME 1
#define HAVE_CLOCK_MONOTONIC 1
#define HAVE_FUTIMENS 1
#define HAVE_POSIX_FADVISE 1
#define HAVE_PROGRAM_INVOCATION_NAME 1
#define HAVE___BUILTIN_BSWAPXX 1
#define HAVE___BUILTIN_ASSUME_ALIGNED 1
#define HAVE_SYS_PARAM_H 1
#define TUKLIB_PHYSMEM_SYSCONF 1
#define HAVE_SYS_PARAM_H 1
#define TUKLIB_CPUCORES_SCHED_GETAFFINITY 1
#define HAVE_MBRTOWC 1
#define HAVE_WCWIDTH 1
#define HAVE_VASPRINTF 1
#define HAVE__MM_MOVEMASK_EPI8 1
#define HAVE_USABLE_CLMUL 1
#define HAVE_LINUX_LANDLOCK 1
#define HAVE_VISIBILITY 1

configure: exit 0
exec_prefix='${prefix}'
host='aarch64-unknown-linux-gnu'
host_alias='aarch64-linux-gnu'
host_cpu='aarch64'
host_os='linux-gnu'
host_vendor='unknown'
htmldir='${docdir}'
includedir='${prefix}/include'
infodir='${datarootdir}/info'
install_sh='${SHELL} /home/runner/work/ohos-python-builder/ohos-python-builder/deps/gdbm-1.26/build-aux/install-sh'
libdir='${exec_prefix}/lib'
libexecdir='${exec_prefix}/libexec'
localedir='${datarootdir}/locale'
localstatedir='${prefix}/var'
mandir='${datarootdir}/man'
mkdir_p='$(MKDIR_P)'
oldincludedir='/usr/include'
pdfdir='${docdir}'
prefix='/opt/deps'
program_transform_name='s,x,x,'
psdir='${docdir}'
runstatedir='${localstatedir}/run'
sbindir='${exec_prefix}/sbin'
sharedstatedir='${prefix}/com'
sysconfdir='${prefix}/etc'
target_alias=''

## ----------- ##
## confdefs.h. ##
## ----------- ##

/* confdefs.h */
#define PACKAGE_NAME "gdbm"
#define PACKAGE_TARNAME "gdbm"
#define PACKAGE_VERSION "1.26"
#define PACKAGE_STRING "gdbm 1.26"
#define PACKAGE_BUGREPORT "bug-gdbm@gnu.org"
#define PACKAGE_URL "http://www.gnu.org/software/gdbm"
#define PACKAGE "gdbm"
#define VERSION "1.26"
#define HAVE_STDIO_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRING_H 1
#define HAVE_INTTYPES_H 1
#define HAVE_STDINT_H 1
#define HAVE_STRINGS_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_UNISTD_H 1
#define HAVE_SYS_PARAM_H 1
#define STDC_HEADERS 1
#define HAVE_DLFCN_H 1
#define LT_OBJDIR ".libs/"
#define HAVE_UNSIGNED_LONG_LONG_INT 1
#define GDBM_THREAD_LOCAL __thread
#define ENABLE_NLS 1
#define HAVE_GETTEXT 1
#define HAVE_DCGETTEXT 1
#define HAVE_SYS_FILE_H 1
#define HAVE_STRING_H 1
#define HAVE_STRINGS_H 1
#define HAVE_LOCALE_H 1
#define HAVE_GETOPT_H 1
#define HAVE_FTRUNCATE 1
#define HAVE_FLOCK 1
#define HAVE_LOCKF 1
#define HAVE_FSYNC 1
#define HAVE_SETLOCALE 1
#define HAVE_GETOPT_LONG 1
#define HAVE_GETLINE 1
#define HAVE_TIMER_SETTIME 1
#define HAVE_GETPAGESIZE 1
#define HAVE_MMAP 1
#define HAVE_MSYNC 1
#define SIZEOF_OFF_T 8
#define HAVE_STRUCT_STAT_ST_BLKSIZE 1
#define HAVE_STRUCT_STAT_ST_MTIM 1
#define GDBM_FAILURE_ATOMIC 1

configure: exit 0
#define HAVE_SOCKET 1
#define HAVE_SETGROUPS 1
#define HAVE_DECL_UT_NAMESIZE 1
#define HAVE_UT_NAMESIZE 1
#define HAVE_OPENPTY 1
#define HAVE_LOGIN_TTY 1
#define HAVE_FORKPTY 1
#define HAVE_FSEEKO 1
#define HAVE_FSTATVFS 1
#define HAVE_FTELLO 1
#define HAVE_STATVFS 1
#define HAVE_DUP2 1
#define HAVE_GETPGRP 1
#define HAVE_SETPGRP 1
#define HAVE_SETNS 1
#define HAVE_UNSHARE 1
#define HAVE_CLOCK_GETTIME 1
#define HAVE_CLOCK_GETRES 1
#define HAVE_CLOCK_SETTIME 1
#define HAVE_CLOCK_NANOSLEEP 1
#define HAVE_NANOSLEEP 1
#define HAVE_DEVICE_MACROS 1
#define SYS_SELECT_WITH_SYS_TIME 1
#define HAVE_GETADDRINFO 1
#define HAVE_GETNAMEINFO 1
#define HAVE_STRUCT_TM_TM_ZONE 1
#define HAVE_TM_ZONE 1
#define HAVE_STRUCT_STAT_ST_RDEV 1
#define HAVE_STRUCT_STAT_ST_BLKSIZE 1
#define HAVE_STRUCT_STAT_ST_BLOCKS 1
#define HAVE_STRUCT_PASSWD_PW_GECOS 1
#define HAVE_STRUCT_PASSWD_PW_PASSWD 1
#define HAVE_SIGINFO_T_SI_BAND 1
#define HAVE_ADDRINFO 1
#define HAVE_SOCKADDR_STORAGE 1
#define HAVE_SOCKADDR_ALG 1
#define HAVE_PROTOTYPES 1
#define HAVE_SOCKETPAIR 1
#define HAVE_GETHOSTBYNAME_R 1
#define HAVE_GETHOSTBYNAME_R 1
#define HAVE_GETHOSTBYNAME_R_6_ARG 1
#define DOUBLE_IS_LITTLE_ENDIAN_IEEE754 1
#define HAVE_ACOSH 1
#define HAVE_ASINH 1
#define HAVE_ATANH 1
#define HAVE_ERF 1
#define HAVE_ERFC 1
#define HAVE_EXPM1 1
#define HAVE_LOG1P 1
#define HAVE_LOG2 1
#define HAVE_BROKEN_SEM_GETVALUE 1
#define HAVE_DECL_RTLD_LAZY 1
#define HAVE_DECL_RTLD_NOW 1
#define HAVE_DECL_RTLD_GLOBAL 1
#define HAVE_DECL_RTLD_LOCAL 1
#define HAVE_DECL_RTLD_NODELETE 1
#define HAVE_DECL_RTLD_NOLOAD 1
#define HAVE_DECL_RTLD_DEEPBIND 0
#define HAVE_DECL_RTLD_MEMBER 0
#define HAVE_WCHAR_H 1
#define SIZEOF_WCHAR_T 4
#define HAVE_GETC_UNLOCKED 1
#define HAVE_READLINE_READLINE_H 1
#define HAVE_STAT_TV_NSEC 1
#define HAVE_NCURSESW 1
#define HAVE_PANELW 1
#define MVWDELCH_IS_EXPRESSION 1
#define HAVE_DEV_PTMX 1
#define HAVE_SOCKLEN_T 1
#define Py_REMOTE_DEBUG 1
#define HAVE_DIRENT_D_TYPE 1
#define HAVE_GETRANDOM_SYSCALL 1
#define HAVE_GETRANDOM 1
#define HAVE_SHM_OPEN 1
#define HAVE_SHM_UNLINK 1
#define PY_SSL_DEFAULT_CIPHERS 1
#define PY_BUILTIN_HASHLIB_HASHES "md5,sha1,sha2,sha3,blake2"
#define _PYTHREAD_NAME_MAXLEN 15

configure: exit 0
am__fastdepCC_TRUE=''
am__include='include'
am__isrc=''
am__leading_dot='.'
am__nodep='_no'
am__quote=''
am__tar='$${TAR-tar} chof - "$$tardir"'
am__untar='$${TAR-tar} xf -'
bindir='${exec_prefix}/bin'
build='x86_64-pc-linux-gnu'
build_alias='x86_64-linux-gnu'
build_cpu='x86_64'
build_os='linux-gnu'
build_vendor='pc'
datadir='${datarootdir}'
datarootdir='${prefix}/share'
docdir='${datarootdir}/doc/${PACKAGE_TARNAME}'
dvidir='${docdir}'
exec_prefix='${prefix}'
host='aarch64-unknown-linux-gnu'
host_alias='aarch64-linux-gnu'
host_cpu='aarch64'
host_os='linux-gnu'
host_vendor='unknown'
htmldir='${docdir}'
includedir='${prefix}/include'
infodir='${datarootdir}/info'
install_sh='${SHELL} /home/runner/work/ohos-python-builder/ohos-python-builder/deps/sqlite-autoconf-3450100/install-sh'
libdir='${exec_prefix}/lib'
libexecdir='${exec_prefix}/libexec'
localedir='${datarootdir}/locale'
localstatedir='${prefix}/var'
mandir='${datarootdir}/man'
mkdir_p='$(MKDIR_P)'
oldincludedir='/usr/include'
pdfdir='${docdir}'
prefix='/opt/deps'
program_transform_name='s,x,x,'
psdir='${docdir}'
runstatedir='${localstatedir}/run'
sbindir='${exec_prefix}/sbin'
sharedstatedir='${prefix}/com'
sysconfdir='${prefix}/etc'
target_alias=''

## ----------- ##
## confdefs.h. ##
## ----------- ##

/* confdefs.h */
#define PACKAGE_NAME "sqlite"
#define PACKAGE_TARNAME "sqlite"
#define PACKAGE_VERSION "3.45.1"
#define PACKAGE_STRING "sqlite 3.45.1"
#define PACKAGE_BUGREPORT "http://www.sqlite.org"
#define PACKAGE_URL ""
#define PACKAGE "sqlite"
#define VERSION "3.45.1"
#define HAVE_STDIO_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRING_H 1
#define HAVE_INTTYPES_H 1
#define HAVE_STDINT_H 1
#define HAVE_STRINGS_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_UNISTD_H 1
#define STDC_HEADERS 1
#define HAVE_DLFCN_H 1
#define LT_OBJDIR ".libs/"
#define HAVE_FDATASYNC 1
#define HAVE_USLEEP 1
#define HAVE_LOCALTIME_R 1
#define HAVE_GMTIME_R 1
#define HAVE_DECL_STRERROR_R 1
#define HAVE_STRERROR_R 1
#define HAVE_POSIX_FALLOCATE 1
#define HAVE_ZLIB_H 1

configure: exit 0
#define HAVE_SYS_TIME_H 1
#define HAVE_SYS_TIMES_H 1
#define HAVE_UNISTD_H 1
#define HAVE_WCTYPE_H 1
#define HAVE_UNISTD_H 1
#define HAVE_GETOPT_H 1
#define HAVE_GETOPT_HEADER 1
#define DECL_ENVIRON 1
#define HAVE_ENVIRON 1
#define HAVE_PUTENV 1
#define HAVE_SETENV 1
#define HAVE_STRDUP 1
#define HAVE_SYS_TIME_SELECT 1
#define SIG_ATOMIC_T volatile sig_atomic_t
#define HAVE_CLOCK_GETTIME 1
#define HAVE_FPATHCONF 1
#define HAVE_GETCWD 1
#define HAVE_GETAUXVAL 1
#define HAVE_GETEGID 1
#define HAVE_GETEUID 1
#define HAVE_GETOPT 1
#define HAVE_GETUID 1
#define HAVE_LOCALECONV 1
#define HAVE_POLL 1
#define HAVE_REMOVE 1
#define HAVE_SELECT 1
#define HAVE_SETBUF 1
#define HAVE_SETBUFFER 1
#define HAVE_SETFSUID 1
#define HAVE_SETVBUF 1
#define HAVE_SIGACTION 1
#define HAVE_SNPRINTF 1
#define HAVE_STRDUP 1
#define HAVE_STRSTR 1
#define HAVE_SYSCONF 1
#define HAVE_TCGETPGRP 1
#define HAVE_TIMES 1
#define HAVE_TSEARCH 1
#define HAVE_VSNPRINTF 1
#define HAVE_PATH_TTYS 1
#define HAVE_GETTTYNAM 1
#define HAVE_ISASCII 1
#define HAVE_TERMIOS_H 1
#define HAVE_UNISTD_H 1
#define HAVE_SYS_IOCTL_H 1
#define HAVE_TCGETATTR 1
#define HAVE_VSSCANF 1
#define HAVE_UNISTD_H 1
#define HAVE_MKSTEMP 1
#define HAVE_SIZECHANGE 1
#define HAVE_POSIX_OPENPT 1
#define HAVE_CONSISTENT_MB_LEN_MAX 1
#define HAVE_VA_COPY 1
#define HAVE_UNISTD_H 1
#define HAVE_FORK 1
#define HAVE_VFORK 1
#define HAVE_WORKING_VFORK 1
#define HAVE_WORKING_FORK 1
#define USE_FOPEN_BIN_R 1
#define USE_OPENPTY_HEADER <pty.h>
#define USE_XTERM_PTY 1
#define HAVE_TYPEINFO 1
#define HAVE_IOSTREAM 1
#define IOSTREAM_NAMESPACE 1
#define SIZEOF_BOOL 1
#define CPP_HAS_STATIC_CAST 1
#define SIZEOF_WCHAR_T 4
#define HAVE_SLK_COLOR 1
#define HAVE_PANEL_H 1
#define HAVE_LIBPANEL 1
#define HAVE_MENU_H 1
#define HAVE_LIBMENU 1
#define HAVE_FORM_H 1
#define HAVE_LIBFORM 1
#define NCURSES_PATHSEP ':'
#define NCURSES_VERSION_STRING "6.5.20240427"
#define NCURSES_OSPEED_COMPAT 1


configure: exit 0
SED=''
SET_MAKE=''
SHELL='/bin/bash'
STRIP=''
TARGET='aarch64-unknown-linux-gnu'
TARGETDIR=''
TARGET_OBJ=''
TESTSUBDIR_FALSE=''
TESTSUBDIR_TRUE=''
VERSION=''
WASM64_MEMORY64=''
ac_ct_AR=''
ac_ct_CC=''
ac_ct_CXX=''
ac_ct_DUMPBIN=''
ac_ct_READELF=''
am__EXEEXT_FALSE=''
am__EXEEXT_TRUE=''
am__fastdepCCAS_FALSE=''
am__fastdepCCAS_TRUE=''
am__fastdepCC_FALSE=''
am__fastdepCC_TRUE=''
am__fastdepCXX_FALSE=''
am__fastdepCXX_TRUE=''
am__include=''
am__isrc=''
am__leading_dot=''
am__nodep=''
am__quote=''
am__rm_f_notfound=''
am__tar=''
am__untar=''
am__xargs_n=''
ax_enable_builddir_sed=''
bindir='${exec_prefix}/bin'
build='x86_64-pc-linux-gnu'
build_alias='x86_64-linux-gnu'
build_cpu='x86_64'
build_os='linux-gnu'
build_vendor='pc'
datadir='${datarootdir}'
datarootdir='${prefix}/share'
docdir='${datarootdir}/doc/${PACKAGE_TARNAME}'
dvidir='${docdir}'
exec_prefix='NONE'
host='aarch64-unknown-linux-gnu'
host_alias='aarch64-linux-gnu'
host_cpu='aarch64'
host_os='linux-gnu'
host_vendor='unknown'
htmldir='${docdir}'
includedir='${prefix}/include'
infodir='${datarootdir}/info'
install_sh=''
libdir='${exec_prefix}/lib'
libexecdir='${exec_prefix}/libexec'
localedir='${datarootdir}/locale'
localstatedir='${prefix}/var'
mandir='${datarootdir}/man'
mkdir_p=''
oldincludedir='/usr/include'
pdfdir='${docdir}'
prefix='/opt/deps'
program_transform_name='s,x,x,'
psdir='${docdir}'
runstatedir='${localstatedir}/run'
sbindir='${exec_prefix}/sbin'
sharedstatedir='${prefix}/com'
sys_symbol_underscore=''
sysconfdir='${prefix}/etc'
target='aarch64-unknown-linux-gnu'
target_alias='aarch64-linux-gnu'
target_cpu='aarch64'
target_os='linux-gnu'
target_vendor='unknown'
tmake_file=''
toolexecdir=''
toolexeclibdir=''

configure: exit 0
```

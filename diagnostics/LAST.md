# Python build failure diagnostics (run 126)
Run: https://github.com/wyy520110/ohos-python-builder/actions/runs/47251125236
Commit: 5b2515df68a5bddc2e885d3ae8ee277fac49acb1
OpenSSL: success; zlib: success; Python: failure; Package: skipped; Upload: skipped
## /tmp/py-build.log
checking for ncurses/curses.h... no
checking for ncurses/ncurses.h... no
checking for ncurses/panel.h... no
checking for curses.h... no
checking for ncurses.h... no
checking for panel.h... no
checking for library containing initscr... no
checking for library containing update_panels... no
checking for term.h... no
checking whether mvwdelch is an expression... no
checking whether WINDOW has _flags... no
checking for curses function is_pad... no
checking for curses function is_term_resized... no
checking for curses function resize_term... no
checking for curses function resizeterm... no
checking for curses function immedok... no
checking for curses function syncok... no
checking for curses function wchgat... no
checking for curses function filter... no
checking for curses function has_key... no
checking for curses function typeahead... no
checking for curses function use_env... no
configure: checking for device files
checking for /dev/ptmx... (cached) yes
checking for /dev/ptc... (cached) no
checking for socklen_t... yes
checking for broken mbstowcs... no
checking for --with-computed-gotos... no value specified
checking whether /bin/clang supports computed gotos... no
checking for --with-tail-call-interp... no value specified
checking for --with-remote-debug... yes
checking for build directories... done
checking for -O2... yes
checking for glibc _FORTIFY_SOURCE/memmove bug... undefined
checking if we need to manually block large inlining in ceval.c... undefined
checking for ensurepip... no
checking if the dirent structure of a d_type field... yes
checking for the Linux getrandom() syscall... yes
checking for the getrandom() function... yes
checking for library containing shm_open... none required
checking for shm_open... yes
checking for shm_unlink... yes
checking for include/openssl/ssl.h in /opt/deps... yes
checking whether compiling and linking against OpenSSL works... yes
checking for --with-openssl-rpath... 
checking whether OpenSSL provides required ssl module APIs... yes
checking whether OpenSSL provides required hashlib module APIs... yes
checking for --with-ssl-default-suites... python
checking for --with-builtin-hashlib-hashes... md5,sha1,sha2,sha3,blake2
checking for --disable-test-modules... yes
checking whether libatomic is needed by <pyatomic.h>... no
checking for stdlib extension module _multiprocessing... yes
checking for stdlib extension module _posixshmem... yes
checking for stdlib extension module fcntl... yes
checking for stdlib extension module mmap... yes
checking for stdlib extension module _socket... yes
checking for stdlib extension module grp... yes
checking for stdlib extension module pwd... yes
checking for stdlib extension module resource... yes
checking for stdlib extension module _scproxy... n/a
checking for stdlib extension module syslog... yes
checking for stdlib extension module termios... yes
checking for stdlib extension module pyexpat... yes
checking for stdlib extension module _elementtree... yes
checking whether C compiler accepts -msse -msse2 -msse3 -msse4.1 -msse4.2... no
checking whether C compiler accepts -mavx2... no
checking for HACL* library linking type... shared
checking for stdlib extension module _md5... yes
checking for stdlib extension module _sha1... yes
checking for stdlib extension module _sha2... yes
checking for stdlib extension module _sha3... yes
checking for stdlib extension module _blake2... yes
checking for stdlib extension module _hmac... yes
checking for stdlib extension module _ctypes... yes
checking for stdlib extension module _curses... missing
checking for stdlib extension module _curses_panel... missing
checking for stdlib extension module _decimal... yes
checking for stdlib extension module _dbm... missing
checking for stdlib extension module _gdbm... missing
checking for stdlib extension module readline... missing
checking for stdlib extension module _sqlite3... missing
checking for stdlib extension module _tkinter... missing
checking for stdlib extension module _uuid... missing
checking for stdlib extension module zlib... yes
checking for stdlib extension module _bz2... missing
checking for stdlib extension module _lzma... yes
checking for stdlib extension module _zstd... yes
checking for stdlib extension module _ssl... yes
checking for stdlib extension module _hashlib... yes
checking for stdlib extension module _testcapi... yes
checking for stdlib extension module _testclinic... yes
checking for stdlib extension module _testclinic_limited... yes
checking for stdlib extension module _testlimitedcapi... yes
checking for stdlib extension module _testinternalcapi... yes
checking for stdlib extension module _testbuffer... yes
checking for stdlib extension module _testimportmultiple... yes
checking for stdlib extension module _testmultiphase... yes
checking for stdlib extension module _testsinglephase... yes
checking for stdlib extension module xxsubtype... yes
checking for stdlib extension module _xxtestfuzz... yes
checking for stdlib extension module _ctypes_test... yes
checking for stdlib extension module xxlimited... yes
checking for stdlib extension module xxlimited_35... yes
configure: creating ./config.status
config.status: creating Makefile.pre
config.status: creating Misc/python.pc
config.status: creating Misc/python-embed.pc
config.status: creating Misc/python-config.sh
config.status: creating Modules/Setup.bootstrap
config.status: creating Modules/Setup.stdlib
config.status: creating Modules/ld_so_aix
config.status: creating pyconfig.h
configure: creating Modules/Setup.local
configure: creating Makefile
maksetup: '_lzma' was handled by previous rule.
maksetup: '_zstd' was handled by previous rule.
maksetup: '_ctypes' was handled by previous rule.
maksetup: '_ctypes_test' was handled by previous rule.
configure:

If you want a release build with all stable optimizations active (PGO, etc),
please run ./configure --enable-optimizations

+ for mod in ssl hashlib
+ grep -qx py_cv_module__ssl=yes config.log
+ for mod in ssl hashlib
+ grep -qx py_cv_module__hashlib=yes config.log
+ cat
+ sed -i '1i\#include "/tmp/gettext_stubs.h"' Modules/_localemodule.c
+ sed -i s/checksharedmods:/checksharedmods_disabled:/ Makefile.pre
+ sed -i s/checksharedmods:/checksharedmods_disabled:/ Makefile
++ nproc
+ make -j4
/bin/clang -c -fno-strict-overflow -fno-strict-aliasing -DNDEBUG -g -O3 -Wall -DNO_GETTEXT -I/opt/deps/include   -std=c11 -Werror=implicit-function-declaration -fvisibility=hidden  -I./Include/internal -I./Include/internal/mimalloc  -I. -I./Include   -fPIC -DPy_BUILD_CORE -o Programs/python.o ./Programs/python.c
/bin/clang -c -fno-strict-overflow -fno-strict-aliasing -DNDEBUG -g -O3 -Wall -DNO_GETTEXT -I/opt/deps/include   -std=c11 -Werror=implicit-function-declaration -fvisibility=hidden  -I./Include/internal -I./Include/internal/mimalloc  -I. -I./Include   -fPIC -DPy_BUILD_CORE -o Parser/token.o Parser/token.c
/bin/clang -c -fno-strict-overflow -fno-strict-aliasing -DNDEBUG -g -O3 -Wall -DNO_GETTEXT -I/opt/deps/include   -std=c11 -Werror=implicit-function-declaration -fvisibility=hidden  -I./Include/internal -I./Include/internal/mimalloc  -I. -I./Include   -fPIC -DPy_BUILD_CORE -o Parser/pegen.o Parser/pegen.c
/bin/clang -c -fno-strict-overflow -fno-strict-aliasing -DNDEBUG -g -O3 -Wall -DNO_GETTEXT -I/opt/deps/include   -std=c11 -Werror=implicit-function-declaration -fvisibility=hidden  -I./Include/internal -I./Include/internal/mimalloc  -I. -I./Include   -fPIC -DPy_BUILD_CORE -o Parser/pegen_errors.o Parser/pegen_errors.c
clang-15: warning: treating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated]
clang-15: warning: treating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated]
error: invalid argument '-std=c11' not allowed with 'C++'
error: invalid argument '-std=c11' not allowed with 'C++'
clang-15: warning: treating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated]
clang-15: warning: treating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated]
error: invalid argument '-std=c11' not allowed with 'C++'
make: *** [Makefile:3281: Parser/pegen.o] Error 1
make: *** Waiting for unfinished jobs....
make: *** [Makefile:3281: Parser/pegen_errors.o] Error 1
error: invalid argument '-std=c11' not allowed with 'C++'
make: *** [Makefile:2073: Programs/python.o] Error 1
make: *** [Makefile:3281: Parser/token.o] Error 1

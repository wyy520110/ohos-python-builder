# Python build failure diagnostics (run 119)

Run: https://github.com/wyy520110/ohos-python-builder/actions/runs/47083582676
Commit: e09a048386068f99f296b8b9aba346f267709a5c

## py-build.log tail (250 lines)
```
checking for working signed char... yes
checking for prototypes... yes
checking for socketpair... yes
checking if sockaddr has sa_len member... no
checking for gethostbyname_r... yes
checking gethostbyname_r with 6 args... yes
checking for __fpu_control... no
checking for __fpu_control in -lieee... no
checking for --with-libm=STRING... default LIBM="-lm"
checking for --with-libc=STRING... default LIBC=""
checking for x64 gcc inline assembler... no
checking whether float word ordering is bigendian... no
checking whether we can use gcc inline assembler to get and set x87 control word... no
checking whether we can use gcc inline assembler to get and set mc68881 fpcr... no
checking for x87-style double rounding... no
checking for acosh... yes
checking for asinh... yes
checking for atanh... yes
checking for erf... yes
checking for erfc... yes
checking for expm1... yes
checking for log1p... yes
checking for log2... yes
checking whether POSIX semaphores are enabled... yes
checking for broken sem_getvalue... yes
checking whether RTLD_LAZY is declared... yes
checking whether RTLD_NOW is declared... yes
checking whether RTLD_GLOBAL is declared... yes
checking whether RTLD_LOCAL is declared... yes
checking whether RTLD_NODELETE is declared... yes
checking whether RTLD_NOLOAD is declared... yes
checking whether RTLD_DEEPBIND is declared... no
checking whether RTLD_MEMBER is declared... no
checking digit size for Python's longs... no value specified
checking for wchar.h... (cached) yes
checking size of wchar_t... 4
checking whether wchar_t is signed... yes
checking whether wchar_t is usable... no
checking whether byte ordering is bigendian... no
checking ABIFLAGS... 
checking SOABI... cpython-314-aarch64-linux-musl
checking LDVERSION... $(VERSION)$(ABIFLAGS)
checking for --with-platlibdir... no
checking for --with-wheel-pkg-dir... no
checking whether right shift extends the sign bit... yes
checking for getc_unlocked() and friends... yes
checking for readline... no
checking for readline/readline.h... yes
checking for readline in -lreadline... no
checking how to link readline... no
checking for broken nice()... no
checking for broken poll()... no
checking for working tzset()... no
checking for tv_nsec in struct stat... yes
checking for tv_nsec2 in struct stat... no
checking for ncursesw... yes
checking for panelw... yes
checking for ncursesw/curses.h... no
checking for ncursesw/ncurses.h... no
checking for ncursesw/panel.h... no
checking for ncurses/curses.h... no
checking for ncurses/ncurses.h... no
checking for ncurses/panel.h... no
checking for curses.h... no
checking for ncurses.h... no
checking for panel.h... no
checking for library containing initscr... no
checking for library containing update_panels... no
checking for term.h... no
checking whether mvwdelch is an expression... yes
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
checking for ensurepip... upgrade
checking if the dirent structure of a d_type field... yes
checking for the Linux getrandom() syscall... yes
checking for the getrandom() function... yes
checking for library containing shm_open... none required
checking for shm_open... yes
checking for shm_unlink... yes
checking for include/openssl/ssl.h in /opt/deps... yes
checking whether compiling and linking against OpenSSL works... no
checking for --with-openssl-rpath... 
checking whether OpenSSL provides required ssl module APIs... no
checking whether OpenSSL provides required hashlib module APIs... no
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
checking for stdlib extension module _bz2... yes
checking for stdlib extension module _lzma... yes
checking for stdlib extension module _zstd... yes
checking for stdlib extension module _ssl... missing
checking for stdlib extension module _hashlib... missing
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
+ grep -Ei 'ssl|crypto|error:' config.log
+ tail -60
conftest.c:471:17: error: use of undeclared identifier 'filter'
conftest.c:471:17: error: use of undeclared identifier 'has_key'
conftest.c:471:17: error: use of undeclared identifier 'typeahead'
conftest.c:471:17: error: use of undeclared identifier 'use_env'
conftest.c:463:24: error: expected expression
configure:30663: checking for include/openssl/ssl.h in /opt/deps
configure:30686: checking whether compiling and linking against OpenSSL works
Trying link with OPENSSL_LDFLAGS=-L/opt/deps/lib; OPENSSL_LIBS=-lssl -lcrypto; OPENSSL_INCLUDES=-I/opt/deps/include
configure:30708: /bin/clang -o conftest  -DNO_GETTEXT -I/opt/deps/include -I/opt/deps/include  -L/opt/deps/lib -Wl,-rpath,'$$ORIGIN/../lib' -Wl,-rpath,'$$ORIGIN/../../../lib' -L/opt/deps/lib conftest.c -lssl -lcrypto -ldl  -lpthread >&5
ld.lld: error: /opt/deps/lib/libssl.so is incompatible with aarch64linux
ld.lld: error: /opt/deps/lib/libcrypto.so is incompatible with aarch64linux
clang-15: error: linker command failed with exit code 1 (use -v to see invocation)
| #include <openssl/ssl.h>
| SSL_new(NULL)
configure:30752: checking for --with-openssl-rpath
configure:30848: checking whether OpenSSL provides required ssl module APIs
configure:30881: /bin/clang -o conftest  -DNO_GETTEXT -I/opt/deps/include -I/opt/deps/include  -L/opt/deps/lib -Wl,-rpath,'$$ORIGIN/../lib' -Wl,-rpath,'$$ORIGIN/../../../lib' -L/opt/deps/lib  conftest.c -ldl  -lpthread -lssl -lcrypto >&5
ld.lld: error: /opt/deps/lib/libssl.so is incompatible with aarch64linux
ld.lld: error: /opt/deps/lib/libcrypto.so is incompatible with aarch64linux
clang-15: error: linker command failed with exit code 1 (use -v to see invocation)
|       #include <openssl/opensslv.h>
|       #include <openssl/ssl.h>
|       #if OPENSSL_VERSION_NUMBER < 0x10101000L
|         #error "OpenSSL >= 1.1.1 is required"
|       static void keylog_cb(const SSL *ssl, const char *line) {}
|       SSL_CTX *ctx = SSL_CTX_new(TLS_client_method());
|       SSL_CTX_set_keylog_callback(ctx, keylog_cb);
|       SSL *ssl = SSL_new(ctx);
|       X509_VERIFY_PARAM *param = SSL_get0_param(ssl);
|       SSL_free(ssl);
|       SSL_CTX_free(ctx);
configure:30913: checking whether OpenSSL provides required hashlib module APIs
configure:30943: /bin/clang -o conftest  -DNO_GETTEXT -I/opt/deps/include -I/opt/deps/include  -L/opt/deps/lib -Wl,-rpath,'$$ORIGIN/../lib' -Wl,-rpath,'$$ORIGIN/../../../lib' -L/opt/deps/lib  conftest.c -ldl  -lpthread  -lcrypto >&5
ld.lld: error: /opt/deps/lib/libcrypto.so is incompatible with aarch64linux
clang-15: error: linker command failed with exit code 1 (use -v to see invocation)
|       #include <openssl/opensslv.h>
|       #include <openssl/evp.h>
|       #if OPENSSL_VERSION_NUMBER < 0x10101000L
|         #error "OpenSSL >= 1.1.1 is required"
configure:30969: checking for --with-ssl-default-suites
clang-15: error: argument unused during compilation: '-msse' [-Werror,-Wunused-command-line-argument]
clang-15: error: argument unused during compilation: '-msse2' [-Werror,-Wunused-command-line-argument]
clang-15: error: argument unused during compilation: '-msse3' [-Werror,-Wunused-command-line-argument]
clang-15: error: argument unused during compilation: '-msse4.1' [-Werror,-Wunused-command-line-argument]
clang-15: error: argument unused during compilation: '-msse4.2' [-Werror,-Wunused-command-line-argument]
| #define PY_SSL_DEFAULT_CIPHERS 1
clang-15: error: argument unused during compilation: '-mavx2' [-Werror,-Wunused-command-line-argument]
| #define PY_SSL_DEFAULT_CIPHERS 1
configure:33689: checking for stdlib extension module _ssl
ac_cv_working_openssl_hashlib=no
ac_cv_working_openssl_ssl=no
py_cv_module__ssl=missing
CONFIG_ARGS=' '\''--build=x86_64-linux-gnu'\'' '\''--host=aarch64-linux-gnu'\'' '\''--prefix=/opt/python-3.14.6-ohos-arm64'\'' '\''--with-openssl=/opt/deps'\'' '\''--disable-ipv6'\'' '\''--with-readline=readline'\'' '\''--with-dbmliborder=gdbm'\'' '\''--enable-shared'\'' '\''--with-build-python=/usr/bin/python3'\'' '\''ac_cv_file__dev_ptmx=yes'\'' '\''ac_cv_file__dev_ptc=no'\'' '\''ac_cv_buggy_getaddrinfo=no'\'' '\''LDFLAGS=-L/opt/deps/lib -Wl,-rpath,'\''\'\'''\''$$ORIGIN/../lib'\''\'\'''\'' -Wl,-rpath,'\''\'\'''\''$$ORIGIN/../../../lib'\''\'\'''\'''\'' '\''CC=/bin/clang'\'' '\''CXX=/bin/clang++'\'' '\''AR=/bin/llvm-ar'\'' '\''RANLIB=/bin/llvm-ranlib'\'' '\''LD=/bin/ld.lld'\'' '\''CFLAGS= -DNO_GETTEXT -I/opt/deps/include'\'' '\''build_alias=x86_64-linux-gnu'\'' '\''host_alias=aarch64-linux-gnu'\'''
MODULE__SSL_FALSE=''
MODULE__SSL_STATE=missing
MODULE__SSL_TRUE='#'
OPENSSL_INCLUDES='-I/opt/deps/include'
OPENSSL_LDFLAGS='-L/opt/deps/lib'
OPENSSL_LIBS='-lssl -lcrypto'
#define PY_SSL_DEFAULT_CIPHERS 1
+ echo 'ERROR: required Python extension _ssl was not enabled'
ERROR: required Python extension _ssl was not enabled
+ exit 1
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

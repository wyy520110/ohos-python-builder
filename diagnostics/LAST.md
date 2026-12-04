# Python build failure diagnostics (run 125)
Run: https://github.com/wyy520110/ohos-python-builder/actions/runs/47250535142
Commit: 652a53a23a8f1781d214a64305ed6783efb5f93d
OpenSSL: failure; zlib: skipped; Python: skipped; Package: skipped; Upload: skipped
## /tmp/py-build.log
Created Makefile
Created include/openssl/configuration.h

**********************************************************************
***                                                                ***
***   OpenSSL has been successfully configured                     ***
***                                                                ***
***   If you encounter a problem while building, please open an    ***
***   issue on GitHub <https://github.com/openssl/openssl/issues>  ***
***   and include the output from the following command:           ***
***                                                                ***
***       perl configdata.pm --dump                                ***
***                                                                ***
***   (If you are new to OpenSSL, you might want to consult the    ***
***   'Troubleshooting' section in the INSTALL.md file first)      ***
***                                                                ***
**********************************************************************
++ nproc
+ make -j4 CC=/bin/clang AR=/opt/ohos-sdk/linux/native/llvm/bin/llvm-ar RANLIB=/opt/ohos-sdk/linux/native/llvm/bin/llvm-ranlib
/usr/bin/perl util/mkinstallvars.pl COMMENT="This file should be used when building against this OpenSSL build, and should never be installed" PREFIX=. BINDIR=apps APPLINKDIR=ms LIBDIR= INCLUDEDIR=include "INCLUDEDIR=./include" ENGINESDIR=engines MODULESDIR=providers "VERSION=3.5.9" "LDLIBS=-ldl -pthread " > builddata.pm
/usr/bin/perl "-I." "-Iutil/perl" "-Mconfigdata" "-MOpenSSL::paramnames" "util/dofile.pl" "-oMakefile" crypto/params_idx.c.in > crypto/params_idx.c
/usr/bin/perl util/mkinstallvars.pl "PREFIX=/opt/deps" BINDIR=bin "LIBDIR=lib" "libdir=/opt/deps/lib" INCLUDEDIR=include APPLINKDIR=include/openssl "ENGINESDIR=/opt/deps/lib/engines-3" "MODULESDIR=/opt/deps/lib/ossl-modules" "PKGCONFIGDIR=/opt/deps/lib/pkgconfig" "CMAKECONFIGDIR=/opt/deps/lib/cmake/OpenSSL" "LDLIBS=-ldl -pthread " "VERSION=3.5.9" > installdata.pm
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/crypto/bn_conf.h.in > include/crypto/bn_conf.h
DEBUG: all keys: APPLINKDIR, BINDIR, CMAKECONFIGDIR, COMMENT, ENGINESDIR, INCLUDEDIR, LDLIBS, LIBDIR, MODULESDIR, PKGCONFIGDIR, PREFIX, VERSION, libdir
Use of uninitialized value in concatenation (.) or string at util/mkinstallvars.pl line 55.
DEBUG: LIBDIR = , libdir =  => Use of uninitialized value in concatenation (.) or string at util/mkinstallvars.pl line 57.
LIBDIR = 
No value given for CMAKECONFIGDIR
No value given for PKGCONFIGDIR
No value given for libdir
DEBUG: PREFIX = . => PREFIX = /tmp/tmp.GusxQcL8mD/openssl-3.5.9
Use of uninitialized value in concatenation (.) or string at util/mkinstallvars.pl line 72.
DEBUG: libdir =  => Use of uninitialized value in concatenation (.) or string at util/mkinstallvars.pl line 75.
libdir = 
DEBUG: BINDIR = apps => BINDIR = /tmp/tmp.GusxQcL8mD/openssl-3.5.9/apps, BINDIR_REL_PREFIX = apps
DEBUG: LIBDIR = Use of uninitialized value in print at util/mkinstallvars.pl line 91.
 => Use of uninitialized value in concatenation (.) or string at util/mkinstallvars.pl line 108.
LIBDIR = /tmp/tmp.GusxQcL8mD/openssl-3.5.9, LIBDIR_REL_PREFIX = 
DEBUG: INCLUDEDIR = [ include, ./include ] => INCLUDEDIR = [ /tmp/tmp.GusxQcL8mD/openssl-3.5.9/include, /tmp/tmp.GusxQcL8mD/openssl-3.5.9/include ], INCLUDEDIR_REL_PREFIX = [ include, ./include ]
DEBUG: APPLINKDIR = ms => APPLINKDIR = /tmp/tmp.GusxQcL8mD/openssl-3.5.9/ms, APPLINKDIR_REL_PREFIX = ms
DEBUG: ENGINESDIR = engines => ENGINESDIR = /tmp/tmp.GusxQcL8mD/openssl-3.5.9/engines, ENGINESDIR_REL_LIBDIR = engines
DEBUG: MODULESDIR = providers => MODULESDIR = /tmp/tmp.GusxQcL8mD/openssl-3.5.9/providers, MODULESDIR_REL_LIBDIR = providers
DEBUG: PKGCONFIGDIR = . => PKGCONFIGDIR = /tmp/tmp.GusxQcL8mD/openssl-3.5.9, PKGCONFIGDIR_REL_LIBDIR = .
DEBUG: CMAKECONFIGDIR = . => CMAKECONFIGDIR = /tmp/tmp.GusxQcL8mD/openssl-3.5.9, CMAKECONFIGDIR_REL_LIBDIR = .
DEBUG: all keys: APPLINKDIR, BINDIR, CMAKECONFIGDIR, COMMENT, ENGINESDIR, INCLUDEDIR, LDLIBS, LIBDIR, MODULESDIR, PKGCONFIGDIR, PREFIX, VERSION, libdir
Use of uninitialized value in join or string at util/mkinstallvars.pl line 157.
DEBUG: LIBDIR = lib, libdir = /opt/deps/lib => LIBDIR = lib
No value given for COMMENT
DEBUG: PREFIX = /opt/deps => PREFIX = /opt/deps
DEBUG: libdir = /opt/deps/lib => libdir = /opt/deps/lib
DEBUG: BINDIR = bin => BINDIR = /opt/deps/bin, BINDIR_REL_PREFIX = bin
DEBUG: LIBDIR = lib => LIBDIR = /opt/deps/lib, LIBDIR_REL_PREFIX = lib
DEBUG: INCLUDEDIR = include => INCLUDEDIR = /opt/deps/include, INCLUDEDIR_REL_PREFIX = include
DEBUG: APPLINKDIR = include/openssl => APPLINKDIR = /opt/deps/include/openssl, APPLINKDIR_REL_PREFIX = include/openssl
DEBUG: ENGINESDIR = /opt/deps/lib/engines-3 => ENGINESDIR = /opt/deps/lib/engines-3, ENGINESDIR_REL_LIBDIR = engines-3
DEBUG: MODULESDIR = /opt/deps/lib/ossl-modules => MODULESDIR = /opt/deps/lib/ossl-modules, MODULESDIR_REL_LIBDIR = ossl-modules
DEBUG: PKGCONFIGDIR = /opt/deps/lib/pkgconfig => PKGCONFIGDIR = /opt/deps/lib/pkgconfig, PKGCONFIGDIR_REL_LIBDIR = pkgconfig
DEBUG: CMAKECONFIGDIR = /opt/deps/lib/cmake/OpenSSL => CMAKECONFIGDIR = /opt/deps/lib/cmake/OpenSSL, CMAKECONFIGDIR_REL_LIBDIR = cmake/OpenSSL
Use of uninitialized value in concatenation (.) or string at util/mkinstallvars.pl line 137.
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/crypto/dso_conf.h.in > include/crypto/dso_conf.h
/usr/bin/perl "-I." "-Iutil/perl" "-Mconfigdata" "-MOpenSSL::paramnames" "util/dofile.pl" "-oMakefile" include/internal/param_names.h.in > include/internal/param_names.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/asn1.h.in > include/openssl/asn1.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/asn1t.h.in > include/openssl/asn1t.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/bio.h.in > include/openssl/bio.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/cmp.h.in > include/openssl/cmp.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/cms.h.in > include/openssl/cms.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/comp.h.in > include/openssl/comp.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/conf.h.in > include/openssl/conf.h
/usr/bin/perl "-I." "-Iutil/perl" "-Mconfigdata" "-MOpenSSL::paramnames" "util/dofile.pl" "-oMakefile" include/openssl/core_names.h.in > include/openssl/core_names.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/crmf.h.in > include/openssl/crmf.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/crypto.h.in > include/openssl/crypto.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/ct.h.in > include/openssl/ct.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/err.h.in > include/openssl/err.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/ess.h.in > include/openssl/ess.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/fipskey.h.in > include/openssl/fipskey.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/lhash.h.in > include/openssl/lhash.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/ocsp.h.in > include/openssl/ocsp.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/opensslv.h.in > include/openssl/opensslv.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/pkcs12.h.in > include/openssl/pkcs12.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/pkcs7.h.in > include/openssl/pkcs7.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/safestack.h.in > include/openssl/safestack.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/srp.h.in > include/openssl/srp.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/ssl.h.in > include/openssl/ssl.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/ui.h.in > include/openssl/ui.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/x509.h.in > include/openssl/x509.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/x509_acert.h.in > include/openssl/x509_acert.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/x509_vfy.h.in > include/openssl/x509_vfy.h
/usr/bin/perl "-I." "-Mconfigdata" "util/dofile.pl" "-oMakefile" include/openssl/x509v3.h.in > include/openssl/x509v3.h
/usr/bin/perl "-I." "-Mconfigdata" "-Mbuilddata" "util/dofile.pl" "-oMakefile" exporters/pkg-config/libcrypto.pc.in > libcrypto.pc
/usr/bin/perl "-I." "-Mconfigdata" "-Mbuilddata" "util/dofile.pl" "-oMakefile" exporters/pkg-config/libssl.pc.in > libssl.pc
/usr/bin/perl "-I." "-Mconfigdata" "-Mbuilddata" "util/dofile.pl" "-oMakefile" exporters/cmake/OpenSSLConfig.cmake.in > OpenSSLConfig.cmake
/usr/bin/perl "-I." "-Mconfigdata" "-Minstalldata" "util/dofile.pl" "-oMakefile" exporters/cmake/OpenSSLConfig.cmake.in > exporters/OpenSSLConfig.cmake
/usr/bin/perl "-I." "-Mconfigdata" "-Minstalldata" "util/dofile.pl" "-oMakefile" exporters/pkg-config/libcrypto.pc.in > exporters/libcrypto.pc
/usr/bin/perl "-I." "-Mconfigdata" "-Minstalldata" "util/dofile.pl" "-oMakefile" exporters/pkg-config/libssl.pc.in > exporters/libssl.pc
/usr/bin/perl "-I." "-Mconfigdata" "-Mbuilddata" "-Mbuilddata" "-Mbuilddata" "util/dofile.pl" "-oMakefile" exporters/pkg-config/openssl.pc.in > openssl.pc
/usr/bin/perl "-I." "-Mconfigdata" "-Mconfigdata" "-Mbuilddata" "util/dofile.pl" "-oMakefile" exporters/cmake/OpenSSLConfigVersion.cmake.in > OpenSSLConfigVersion.cmake
/usr/bin/perl "-I." "-Mconfigdata" "-Mconfigdata" "-Minstalldata" "util/dofile.pl" "-oMakefile" exporters/cmake/OpenSSLConfigVersion.cmake.in > exporters/OpenSSLConfigVersion.cmake
/usr/bin/perl "-I." "-Mconfigdata" "-Mconfigdata" "-Mconfigdata" "-Minstalldata" "util/dofile.pl" "-oMakefile" exporters/pkg-config/openssl.pc.in > exporters/openssl.pc
"make" depend && "make" _build_sw
make[1]: Entering directory '/tmp/tmp.GusxQcL8mD/openssl-3.5.9'
make[1]: Leaving directory '/tmp/tmp.GusxQcL8mD/openssl-3.5.9'
make[1]: Entering directory '/tmp/tmp.GusxQcL8mD/openssl-3.5.9'
/bin/clang  -I. -Iinclude -Iapps/include  -fPIC -pthread -Wall -O3 -DOPENSSL_USE_NODELETE -DOPENSSL_PIC -DOPENSSLDIR="\"/etc/ssl\"" -DENGINESDIR="\"/opt/deps/lib/engines-3\"" -DMODULESDIR="\"/opt/deps/lib/ossl-modules\"" -DOPENSSL_BUILDING_OPENSSL -DNDEBUG  -MMD -MF apps/lib/libapps-lib-app_libctx.d.tmp -c -o apps/lib/libapps-lib-app_libctx.o apps/lib/app_libctx.c
/bin/clang  -I. -Iinclude -Iapps/include  -fPIC -pthread -Wall -O3 -DOPENSSL_USE_NODELETE -DOPENSSL_PIC -DOPENSSLDIR="\"/etc/ssl\"" -DENGINESDIR="\"/opt/deps/lib/engines-3\"" -DMODULESDIR="\"/opt/deps/lib/ossl-modules\"" -DOPENSSL_BUILDING_OPENSSL -DNDEBUG  -MMD -MF apps/lib/libapps-lib-app_params.d.tmp -c -o apps/lib/libapps-lib-app_params.o apps/lib/app_params.c
/bin/clang  -I. -Iinclude -Iapps/include  -fPIC -pthread -Wall -O3 -DOPENSSL_USE_NODELETE -DOPENSSL_PIC -DOPENSSLDIR="\"/etc/ssl\"" -DENGINESDIR="\"/opt/deps/lib/engines-3\"" -DMODULESDIR="\"/opt/deps/lib/ossl-modules\"" -DOPENSSL_BUILDING_OPENSSL -DNDEBUG  -MMD -MF apps/lib/libapps-lib-app_provider.d.tmp -c -o apps/lib/libapps-lib-app_provider.o apps/lib/app_provider.c
/bin/clang  -I. -Iinclude -Iapps/include  -fPIC -pthread -Wall -O3 -DOPENSSL_USE_NODELETE -DOPENSSL_PIC -DOPENSSLDIR="\"/etc/ssl\"" -DENGINESDIR="\"/opt/deps/lib/engines-3\"" -DMODULESDIR="\"/opt/deps/lib/ossl-modules\"" -DOPENSSL_BUILDING_OPENSSL -DNDEBUG  -MMD -MF apps/lib/libapps-lib-app_rand.d.tmp -c -o apps/lib/libapps-lib-app_rand.o apps/lib/app_rand.c
clang-15clang-15: warning: treating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated]
: warning: treating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated]
clang-15: warning: treating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated]
clang-15: warning: treating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated]
In file included from apps/lib/app_params.c:10:
apps/include/apps.h:63:59: error: invalid parameter name: 'private' is a keyword
BIO *bio_open_owner(const char *filename, int format, int private);
                                                          ^
apps/include/apps.h:66:68: error: invalid parameter name: 'private' is a keyword
int mem_bio_to_file(BIO *in, const char *filename, int format, int private);
                                                                   ^
In file included from apps/lib/app_provider.c:10:
apps/include/apps.h:63:59: error: invalid parameter name: 'private' is a keyword
BIO *bio_open_owner(const char *filename, int format, int private);
                                                          ^
apps/include/apps.h:66:68: error: invalid parameter name: 'private' is a keyword
int mem_bio_to_file(BIO *in, const char *filename, int format, int private);
                                                                   ^
In file included from apps/lib/app_rand.c:11:
apps/include/apps.h:63:59: error: invalid parameter name: 'private' is a keyword
BIO *bio_open_owner(const char *filename, int format, int private);
                                                          ^
apps/include/apps.h:66:68: error: invalid parameter name: 'private' is a keyword
int mem_bio_to_file(BIO *in, const char *filename, int format, int private);
                                                                   ^
2 errors generated.
make[1]: *** [Makefile:4865: apps/lib/libapps-lib-app_params.o] Error 1
make[1]: *** Waiting for unfinished jobs....
2 errors generated.
2 errors generated.
In file included from apps/lib/app_libctx.c:10:
apps/include/apps.h:63:59: error: invalid parameter name: 'private' is a keyword
BIO *bio_open_owner(const char *filename, int format, int private);
                                                          ^
apps/include/apps.h:66:68: error: invalid parameter name: 'private' is a keyword
int mem_bio_to_file(BIO *in, const char *filename, int format, int private);
                                                                   ^
make[1]: *** [Makefile:4881: apps/lib/libapps-lib-app_rand.o] Error 1
2 errors generated.
make[1]: *** [Makefile:4873: apps/lib/libapps-lib-app_provider.o] Error 1
make[1]: *** [Makefile:4857: apps/lib/libapps-lib-app_libctx.o] Error 1
make[1]: Leaving directory '/tmp/tmp.GusxQcL8mD/openssl-3.5.9'
make: *** [Makefile:3276: build_sw] Error 2
+ rm -rf -- /tmp/tmp.GusxQcL8mD

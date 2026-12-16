#!/bin/sh
# Uses the same arguments as the openjdk port, but adds --disable-dtrace.
# Change this to fastdebug for a debug build
LEVEL=release
LOCAL_BASE=/usr/local
CFLAGS="-Wno-unused-but-set-parameter -Wno-bitwise-instead-of-logical -Wno-error=deprecated-non-prototype"
if [ "$LEVEL" = fastdebug ]; then DBGSYM=internal; else DBGSYM=none; fi
ac_cv_path_SED=$LOCAL_BASE/bin/gsed bash ./configure \
  --with-conf-name=bsd-x86_64-server-$LEVEL \
  --with-debug-level=$LEVEL \
  --with-native-debug-symbols=$DBGSYM \
  --with-boot-jdk=$LOCAL_BASE/openjdk25 \
  --disable-ccache --disable-javac-server --disable-dtrace \
  --disable-warnings-as-errors \
  --with-toolchain-type=clang \
  --with-extra-cflags="$CFLAGS" --with-extra-cxxflags="$CFLAGS" \
  --with-alsa=$LOCAL_BASE --with-cups=$LOCAL_BASE --with-fontconfig=$LOCAL_BASE \
  --with-freetype=system --with-giflib=system \
  --with-giflib-include=$LOCAL_BASE/include --with-giflib-lib=$LOCAL_BASE/lib \
  --with-harfbuzz=system --with-lcms=system --with-libjpeg=system \
  --with-libpng=system --with-zlib=system \
  --with-num-cores=$(sysctl -n hw.ncpu) \
  --x-includes=$LOCAL_BASE/include --x-libraries=$LOCAL_BASE/lib

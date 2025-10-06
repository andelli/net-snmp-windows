#!/usr/bin/env bash
# ===================================================
#  Net-SNMP 5.9.4 auto-build (local source, no download)
#  Environment: MSYS2 MinGW 64-bit
# ===================================================
set -e

echo "=== [1/4] Install required dependencies ==="
pacman -S --needed --noconfirm base-devel \
  mingw-w64-x86_64-toolchain \
  mingw-w64-x86_64-openssl \
  mingw-w64-x86_64-libiconv \
  mingw-w64-x86_64-pkg-config \
  mingw-w64-x86_64-perl \
  mingw-w64-x86_64-python

echo "=== [2/4] Go to Net-SNMP source directory ==="
# Ganti path ini kalau folder kamu berbeda
cd ~/net-snmp-5.9.4

echo "=== [3/4] Configure build ==="
./configure \
  --prefix=/mingw64 \
  --with-default-snmp-version=2 \
  --with-sys-contact="admin@example.com" \
  --with-sys-location="Windows" \
  --without-perl-modules \
  --disable-embedded-perl \
  --without-perl \
  --enable-shared \
  --disable-static \
  --with-logfile=/var/log/snmpd.log \
  --with-persistent-directory=/var/net-snmp

echo "=== [4/4] Build & install ==="
make -j$(nproc)
make install

echo
echo "✅ DONE! Net-SNMP installed to /mingw64/bin"
echo "   Test with:"
echo "      /mingw64/bin/snmpget --version"
echo "      /mingw64/bin/snmpd -v"

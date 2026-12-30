#!/bin/sh
# Builds lumen-os-amd64.iso. Needs Docker running. Usage: sh build.sh
set -eu
if [ ! -f /.dockerenv ]; then
  exec docker run --rm --privileged --platform linux/amd64 \
    -v "$(cd "$(dirname "$0")" && pwd)":/src debian:trixie sh /src/build.sh
fi
apt-get update
apt-get install -y live-build
mkdir -p /tmp/lumen && cd /tmp/lumen
lb config --distribution trixie --architectures amd64 \
  --archive-areas "main contrib non-free-firmware" \
  --apt-recommends false --binary-images iso-hybrid \
  --debian-installer none --memtest none --iso-volume LUMEN \
  --bootappend-live "boot=live components quiet"
cp -a /src/config/. config/
chmod +x config/hooks/normal/*.hook.chroot
lb build
cp ./*.iso /src/lumen-os-amd64.iso
echo "Done: lumen-os-amd64.iso"

#!/usr/bin/env sh

qemu-system-x86_64 \
  -enable-kvm \
  -display sdl,gl=on \
  -m 4G \
  -cpu host \
  -machine q35 \
  -kernel diogenes
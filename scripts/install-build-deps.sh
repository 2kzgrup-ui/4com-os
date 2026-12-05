#!/bin/sh
set -eu

if [ "$(id -u)" -eq 0 ]; then
  SUDO=""
elif command -v sudo >/dev/null 2>&1; then
  SUDO="sudo"
else
  printf '%s\n' 'Este script precisa de root ou sudo.' >&2
  exit 1
fi

${SUDO} apt-get update
${SUDO} apt-get install -y \
  live-build debootstrap squashfs-tools xorriso \
  grub-pc-bin grub-efi-amd64-bin mtools dosfstools \
  rsync ca-certificates git

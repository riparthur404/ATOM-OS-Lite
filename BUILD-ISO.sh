#!/bin/sh
set -eu
if [ "$(id -u)" -ne 0 ]; then
  echo "Lance ce script en root : sudo ./BUILD-ISO.sh" >&2
  exit 1
fi
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends live-build debootstrap xorriso squashfs-tools grub-pc-bin grub-efi-amd64-bin grub-efi-ia32-bin mtools dosfstools rsync curl ca-certificates
lb clean
lb config
lb build
ISO="$(find . -maxdepth 3 -type f -name '*.iso' -print -quit)"
if [ -z "$ISO" ]; then
  echo "Erreur : live-build n'a produit aucun fichier ISO." >&2
  exit 1
fi
echo "ISO créée : $ISO"

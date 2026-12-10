#!/bin/sh
set -eu
ROOT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
cd "$ROOT_DIR"
if [ "$(id -u)" -ne 0 ]; then
  echo "Lance ce script en root : sudo ./BUILD-ISO.sh" >&2
  exit 1
fi
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends \
  live-build debootstrap xorriso squashfs-tools \
  grub-pc-bin grub-efi-amd64-bin grub-efi-ia32-bin \
  mtools dosfstools rsync curl ca-certificates
find scripts -type f -name '*.sh' -exec sh -n {} \;
find config/hooks -type f -name '*.hook.chroot' -exec sh -n {} \;
mkdir -p config/includes.chroot/usr/share/atom-os-lite/scripts
cp -f scripts/*.sh config/includes.chroot/usr/share/atom-os-lite/scripts/
find config/hooks -type f -name '*.hook.chroot' -exec chmod 0755 {} \;
find config/includes.chroot/usr/share/atom-os-lite/scripts -type f -name '*.sh' -exec chmod 0755 {} \;
lb clean
sh ./auto/config
lb build
ISO="$(find . -maxdepth 4 -type f -name '*.iso' -print -quit)"
if [ -z "$ISO" ]; then
  echo "Erreur : live-build n'a produit aucun fichier ISO." >&2
  exit 1
fi
sha256sum "$ISO"
echo "ISO créée : $ISO"

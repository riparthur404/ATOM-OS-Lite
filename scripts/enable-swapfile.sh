#!/bin/sh
set -eu
SIZE=1G
if [ "$#" -ge 1 ]; then SIZE="$1"; fi
case "$SIZE" in
  *[!0-9GgMmKk]*|'') echo "Taille invalide. Exemple : 1G ou 512M." >&2; exit 2 ;;
esac
if [ "$(id -u)" -ne 0 ]; then
  exec sudo "$0" "$SIZE"
fi
if [ -e /swapfile ]; then
  echo "/swapfile existe déjà ; aucune modification." >&2
  exit 1
fi
command -v fallocate >/dev/null 2>&1 || { echo "fallocate est introuvable." >&2; exit 1; }
fallocate -l "$SIZE" /swapfile
chmod 600 /swapfile
mkswap /swapfile
swapon /swapfile
grep -q '^/swapfile ' /etc/fstab || echo '/swapfile none swap sw 0 0' >> /etc/fstab
echo "Swap de $SIZE activé. Vérifie l'espace libre avant d'utiliser une taille plus grande."

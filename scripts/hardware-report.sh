#!/bin/sh
set -eu
echo "=== ATOM OS — rapport matériel ==="
echo "-- CPU --"
lscpu || true
echo "-- RAM --"
free -h || true
echo "-- PCI / Wi-Fi --"
lspci -nnk || true
echo "-- USB --"
lsusb || true
echo "-- Firmware UEFI --"
if [ -d /sys/firmware/efi ]; then
  echo "Démarré en UEFI"
  [ -d /sys/firmware/efi/efivars ] && echo "Variables EFI disponibles" || true
else
  echo "Démarré en mode BIOS/Legacy"
fi

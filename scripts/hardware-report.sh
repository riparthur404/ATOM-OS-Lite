#!/bin/sh
set -u
printf '%s\n' "===== ATOM OS LITE : RAPPORT MATERIEL =====" "--- SYSTEME ---"
uname -a
[ -r /etc/os-release ] && cat /etc/os-release
printf '%s\n' "--- CPU ---"
command -v lscpu >/dev/null 2>&1 && lscpu || true
printf '%s\n' "--- MEMOIRE ---"
free -h 2>/dev/null || true
printf '%s\n' "--- STOCKAGE ---"
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT 2>/dev/null || true
df -h /
printf '%s\n' "--- PCI / WIFI ---"
lspci -nnk 2>/dev/null || true
printf '%s\n' "--- USB ---"
lsusb 2>/dev/null || true
printf '%s\n' "--- RESEAU ---"
ip -brief link 2>/dev/null || true
rfkill list 2>/dev/null || true
printf '%s\n' "--- UEFI ---"
if [ -d /sys/firmware/efi ]; then
  echo "Demarrage UEFI"
else
  echo "Demarrage BIOS/Legacy"
fi
echo "Rapport termine."

#!/usr/bin/env bash
# Read-only GaleOS device audit for Redmi 13C (gale).
# Does not modify partitions, firmware, boot images, or user data.
set -u

section() { printf '\n===== %s =====\n' "$1"; }

section "DEVICE"
for key in ro.product.manufacturer ro.product.brand ro.product.model ro.product.device ro.product.name ro.product.board; do
  printf '%s: %s\n' "$key" "$(getprop "$key")"
done

section "ANDROID / FIRMWARE"
for key in ro.build.version.release ro.build.version.sdk ro.build.version.incremental ro.build.fingerprint ro.build.display.id ro.boot.hardware ro.hardware; do
  printf '%s: %s\n' "$key" "$(getprop "$key")"
done

section "KERNEL / ABI"
uname -a
printf 'ABILIST: %s\n' "$(getprop ro.product.cpu.abilist)"
printf 'PAGE_SIZE: '
getconf PAGE_SIZE 2>/dev/null || echo "unavailable"

section "MEMORY"
grep -E '^(MemTotal|MemAvailable):' /proc/meminfo 2>/dev/null || true

section "STORAGE"
df -h /data /sdcard 2>/dev/null || df -h

section "PARTITION NAMES (NO CONTENT READ)"
if [ -d /dev/block/by-name ]; then
  ls -1 /dev/block/by-name 2>/dev/null | sort
elif [ -d /dev/block/bootdevice/by-name ]; then
  ls -1 /dev/block/bootdevice/by-name 2>/dev/null | sort
else
  echo "Partition-name directory not visible without additional permissions."
fi

section "END"
echo "Audit complete. No changes were made."

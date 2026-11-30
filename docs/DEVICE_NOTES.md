# Device notes — gale

## Current target record

| Field | Value |
|---|---|
| Marketing name | Xiaomi Redmi 13C 4G |
| Codename | `gale` |
| Reported model | `23106RN0DA` |
| SoC | MediaTek Helio G85 / MT6768 |
| Existing stock firmware reported by user | MIUI Global `V14.0.8.0.TGPMIXM`, Android 13 |
| Official LineageOS branch | `lineage-24.0` |

## Variant caution

The LineageOS wiki groups Redmi 13C, Redmi 13C NFC and POCO C65 under the `gale` device family and warns that peripherals can differ. Do not assume NFC, camera modules, modem configuration, or other peripherals are identical across variants.

## Firmware caution

The current official LineageOS installation guide for Redmi 13C says the device must have the required Android 15 stock firmware before installation. The user's reported Android 13 MIUI build does not satisfy that requirement. This is an installation prerequisite, not an instruction to update now.

Do not update firmware or flash any partitions as part of this repository setup. Verify the exact model, variant, and current official firmware package before planning an installation.

## Sources

- https://wiki.lineageos.org/devices/gale/
- https://wiki.lineageos.org/devices/gale/build/
- https://wiki.lineageos.org/devices/gale/install/

These upstream sources may change. Re-check them before each build or installation.


## Read-only partition audit (user-reported)

Collected on the running device using read-only `ls`, `getprop`, and `blockdev --getsize64` commands. No partitions were written.

| Item | Observed value |
|---|---|
| Active slot | `_b` |
| `boot_a`, `boot_b` | 67,108,864 bytes (64 MiB) each |
| `vendor_boot_a`, `vendor_boot_b` | 67,108,864 bytes (64 MiB) each |
| `dtbo_a`, `dtbo_b` | 8,388,608 bytes (8 MiB) each |
| `vbmeta_a`, `vbmeta_b` | 8,388,608 bytes (8 MiB) each |
| `super` | 7,516,192,768 bytes (7 GiB) |

The visible by-name partition list includes paired A/B boot, vendor_boot, dtbo, vbmeta, and other firmware partitions, plus a `super` container. These observations are a device snapshot, not a complete partition map or flashing recipe. Do not infer image compatibility or safe flash targets from sizes alone.

The current official LineageOS installation guide for the Redmi 13C uses a `vendor_boot.img` recovery image and instructs flashing it to `vendor_boot`. It also requires Android 15 stock firmware before installation. The user's audited stock firmware is Android 13, so this prerequisite is not currently met.

Re-check the official guide and exact firmware requirement before any installation:
- https://lineageos.github.io/lineage_wiki/devices/gale/install/variant1/
- https://lineageos.github.io/lineage_wiki/devices/gale/build/variant1/


## Additional read-only identity and firmware audit

User-reported property output:
- `ro.product.device=gale`
- `ro.product.vendor.device=gale`
- `ro.build.version.release=13`
- `ro.build.version.incremental=V14.0.8.0.TGPMIXM`
- `ro.boot.hwc=Global`
- `ro.boot.hwversion=1.29.0`

This confirms the reported device codename and Global hardware region. The installed build suffix `MIXM` is consistent with Global firmware. It does not establish that a newer package is safe to install by itself.

### Android 15 Global firmware research lead (not an install recommendation)

The official LineageOS guide requires Android 15 stock firmware for `gale`. Public firmware indexes list Global Android 15 packages using the `VGPMIXM` suffix, including the `OS2.0.x.VGPMIXM` family. These indexes are discovery references only; before any update, resolve the exact package from Xiaomi's official CDN, confirm it is for `gale_global`, verify the full package name and checksum where published, and confirm the update path for this exact current build.

Do not treat this research lead as permission to flash a recovery ZIP or Fastboot TGZ. The package types have different installation methods and risks. No package has been selected or downloaded.

Research references:
- https://mirom.ezbox.idv.tw/en/phone/gale/roms-global-stable/
- https://xiaomihive.com/firmware/gale/

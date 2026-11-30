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

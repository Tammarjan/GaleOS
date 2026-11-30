# GaleOS installation readiness

## Current status: NOT READY TO FLASH

This file records verified prerequisites and the remaining blockers for the user's Redmi 13C 4G (`gale`). It is a safety checklist, not a flashing script.

## Device observations

- Model reported by device audit: Xiaomi Redmi 13C 4G, `23106RN0DA`.
- Codename: `gale`.
- Stock firmware reported: MIUI Global `V14.0.8.0.TGPMIXM`, Android 13.
- Active slot at audit: `_b`.
- A/B boot and vendor_boot partitions: 64 MiB each.
- A/B dtbo and vbmeta partitions: 8 MiB each.
- `super` container: 7,516,192,768 bytes.
- User reports bootloader unlocked, Magisk root, and TWRP installed.
- Build host: no PC; Colab free runtime tested at about 12.7 GiB RAM and 107.6 GB storage, below the official build guide's stated requirements.

## Official upstream requirements checked

The official LineageOS Redmi 13C installation guide currently states:
- Required stock firmware: Android 15 (check Android version, not vendor OS version).
- Device must be booted into stock OS at least once and calls/SMS should be verified before installation.
- Official LineageOS recovery image is named `vendor_boot.img` and the guide recommends its own recovery; other recoveries may not work for install/update.
- Installation instructions require a computer with ADB and Fastboot.
- The current build guide lists branch `lineage-24.0` and recommends a recent x86_64 host with 64 GB RAM and 400 GB storage for LineageOS 21 and newer.

Sources (re-check immediately before any future action):
- https://lineageos.github.io/lineage_wiki/devices/gale/install/variant1/
- https://lineageos.github.io/lineage_wiki/devices/gale/build/variant1/

## Hard blockers

1. The audited Android 13 firmware does not meet the guide's Android 15 firmware prerequisite.
2. The current free Colab runtime is substantially below the documented build RAM and storage requirements.
3. No complete ROM source tree has been synced and no ROM has been compiled.
4. The exact Android 15 firmware package and its compatibility with the reported model/region have not yet been verified.
5. No validated recovery/fastboot workflow has been established for the user's phone-only setup.
6. The user checked the built-in MIUI updater on 2026-11-30; it displayed “No updates available.” This confirms no OTA was offered in that check, not that no newer official firmware exists.

## Firmware research note (not an installation approval)

Third-party firmware indexes currently list a Global Android 15 package family for `gale_global`, including `OS2.0.209.0.VGPMIXM` (HyperOS 2 / Android 15). They describe separate Recovery ZIP and Fastboot TGZ packages. The built-in updater did not offer an update to this user at the time of checking.

These indexes are discovery aids, not Xiaomi's own confirmation that this specific phone should install a particular package from Android 13. Do not use an incremental OTA package unless its stated source build exactly matches the phone. Do not sideload a full Recovery ZIP or flash a Fastboot TGZ until Xiaomi package provenance, model/region match, downgrade/upgrade path, anti-rollback constraints, root/recovery state, and data-loss implications have been checked.

Research references:
- https://mirom.ezbox.idv.tw/en/phone/gale/roms-global-stable/
- https://miuirom.org/phones/redmi-13c

## Safe next actions (read-only until prerequisites are solved)

1. Confirm exact product/variant and region from stock system properties and firmware metadata.
2. Research the exact official Android 15 stock firmware package for that variant; verify package integrity and source before any update is considered.
3. Preserve the user's existing full backup and confirm a separate copy exists before any firmware change.
4. Identify a genuinely free, persistent x86_64 Linux build host meeting upstream requirements. Do not start a full source sync on undersized Colab/GitHub runners.
5. Only after firmware and build prerequisites are met, review the official install guide line-by-line and prepare a recovery/rollback plan.

## Explicit prohibitions

- Do not flash `boot`, `vendor_boot`, `lk`, `vbmeta`, `preloader`, or any other partition based only on partition names or sizes.
- Do not switch active slots, wipe/format data, relock the bootloader, or install firmware until the exact package and recovery route are verified.
- Do not treat the currently installed TWRP as interchangeable with official LineageOS recovery.
- Do not claim GaleOS/LineageOS has been built until a complete successful build artifact exists.


## Candidate Global Android 15 firmware found (research only)

A firmware index currently lists this candidate for Redmi 13C / POCO C65 codename `gale`, Global region:
- Build: `OS2.0.209.0.VGPMIXM`
- Android: 15
- Recovery package filename: `gale_global-ota_full-OS2.0.209.0.VGPMIXM-user-15.0-386b5b1265.zip`
- Fastboot package filename: `gale_global_images_OS2.0.209.0.VGPMIXM_20260917.0000.00_15.0_global_bfd361533b.tgz`
- Third-party indexes list approximate sizes 4.6 GB and 7.3 GB and MD5 values, but these have not been independently validated against a downloaded file.

Research pages:
- https://rom.123wen.cn/en/firmware/redmi-13c-gale/global/os2.0.209.0.vgpmixm/
- https://mirom.ezbox.idv.tw/en/phone/gale/

Important: these are third-party indexes that say their download links point to Xiaomi CDN. The direct download-link click could not be independently resolved in this research session. No file has been downloaded, its checksum has not been verified, and this candidate is NOT approved for installation.

The recovery ZIP and Fastboot TGZ are not interchangeable. The device currently runs Android 13, is rooted with Magisk, and has third-party TWRP according to user reports. The safe Android 13-to-Android 15 update path for this exact modified state remains unverified. Do not sideload the ZIP in TWRP or flash the TGZ using improvised phone-only commands. Official LineageOS instructions separately require Android 15 firmware and a computer with ADB/Fastboot.


## Root configuration audit (user-reported, read-only)

On 2026-11-30 the user ran:
```text
Magisk version: 31.1:MAGISK:R
Magisk path: /debug_ramdisk
Installed modules: (empty listing)
```

Interpretation limits:
- Magisk 31.1 is installed and the shell reports its path as `/debug_ramdisk`.
- The modules directory listing returned no entries at the time of the check.
- This does not prove that the stock boot image is untouched, nor does it establish which exact partition/image Magisk patched.
- Preserve a verified copy of the original matching firmware images before any update. Do not uninstall Magisk or restore/flash boot images until the exact current firmware and slot mapping are verified.


## Boot security state audit (user-reported, read-only)

On 2026-11-30 the user ran:
```text
ro.boot.slot_suffix = _b
ro.boot.verifiedbootstate = orange
ro.boot.vbmeta.device_state = unlocked
ro.twrp.version = (empty)
```

Interpretation:
- Active slot remains `_b` at this check.
- Verified Boot state `orange` and vbmeta device state `unlocked` are consistent with an unlocked bootloader / modified verified-boot chain.
- The empty `ro.twrp.version` property does not establish whether TWRP is installed or absent.
- No conclusion about exact patched boot/vendor_boot image can be made from these properties.


## Original stock Fastboot ROM used during recovery/root workflow

The user confirms that the original MIUI 14 Global Fastboot ROM downloaded in the 2026-11-28 workflow was used on 2026-11-30 to extract `boot.img` for the TWRP/Magisk setup.

Recorded package details from that workflow:
- Filename: `gale_global_images_V14.0.8.0.TGPMIXM_20240122.0000.00_13.0_global_b1cb991098.tgz`
- Build: `V14.0.8.0.TGPMIXM`
- Android: 13
- Region: Global
- Expected MD5 recorded at download time: `b1cb9910983bfdaf8f50465075e6cd95`

The user confirms the archive was downloaded and its `boot.img` was extracted/used. Its current on-device storage location and whether the original archive is still retained have not been verified. The extracted `boot.img` is not necessarily an unmodified boot image after Magisk patching; keep original and patched images clearly separate. This Android 13 package is a useful matching reference for the currently reported firmware, but it does not satisfy the Android 15 prerequisite for the current official LineageOS install guide.

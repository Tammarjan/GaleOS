# GaleOS

**A device-focused custom Android ROM project for Xiaomi Redmi 13C 4G (gale).**

GaleOS is being developed from the official LineageOS device support for `gale`. The first milestone is a reproducible, unmodified LineageOS 24.0 build. Branding and carefully tested device-specific changes come only after a clean baseline build is verified.

## Target device

- Device: Xiaomi Redmi 13C 4G
- Codename: `gale`
- User's reported model: `23106RN0DA`
- SoC: MediaTek Helio G85 (MT6768)
- Base branch: `lineage-24.0`
- Official device guide: https://wiki.lineageos.org/devices/gale/
- Official build guide: https://wiki.lineageos.org/devices/gale/build/

> **Variant warning:** LineageOS groups Redmi 13C, Redmi 13C NFC and POCO C65 under the `gale` family, but their peripherals can differ. Confirm the exact model and variant before using any image.

## Development principles

1. Build and boot a clean upstream baseline before adding customizations.
2. Keep device-specific changes in reviewable commits.
3. Never invent or substitute vendor blobs, firmware, kernel sources, or partition layouts.
4. Do not publish test images as stable releases.
5. Do not flash a build until its provenance, checksums, install instructions, and recovery path have been checked.

## Build status

- [x] GitHub project created
- [x] Official LineageOS device/build documentation checked
- [x] Free build-host feasibility assessed
- [x] Lightweight GitHub Actions project validation added
- [ ] Build host with sufficient RAM and storage secured
- [ ] Upstream baseline source synced
- [ ] Device-specific vendor blobs prepared
- [ ] First clean build completed
- [ ] Boot and hardware validation completed
- [ ] GaleOS customizations started

## Important build-host limitation

The official guide recommends a recent x86_64 host, at least 64 GB RAM and approximately 400 GB storage for LineageOS 21 and newer. A tested free Google Colab session in this project reported 2 CPU cores, about 12.7 GB RAM and 107.62 GB total storage; it is not a viable full-build host.

Standard GitHub-hosted public runners, Oracle Always Free, and the notebook options assessed are also below the required resources. GitHub Actions is configured only for lightweight project validation; its validation workflow has passed.

No verified free hosted build machine currently meets the required architecture, RAM and storage. No paid cloud service, trial requiring a payment method, or subscription is part of this project. Do not start a full source sync on an undersized runtime. See [docs/HOSTING.md](docs/HOSTING.md) for the assessment.

## Repository layout

- `docs/BUILD_PLAN.md` — staged development and verification plan
- `docs/DEVICE_NOTES.md` — known device identity and compatibility cautions
- `docs/DEVICE_AUDIT.md` — safe, read-only handset audit procedure
- `tools/device-audit.sh` — read-only Termux audit script
- `docs/HOSTING.md` — free build-host assessment
- `.github/workflows/project-validation.yml` — lightweight documentation validation

## Safety

This repository is development material, not an installable ROM. Nothing here authorizes flashing, formatting, changing firmware, or relocking the bootloader. Follow the official device installation guide for any eventual installation, and make a complete backup first.

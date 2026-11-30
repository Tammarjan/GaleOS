# GaleOS build and validation plan

## Stage 0 — Establish a safe baseline

- Confirm the exact handset variant from Settings and hardware identifiers.
- Keep the bootloader unlocked; do not relock it during development.
- Preserve the existing stock firmware package and a tested recovery route.
- Record current firmware/build fingerprint, partition scheme, and recovery version.
- Do not wipe or flash during source preparation.

## Stage 1 — Obtain a suitable build host

The official LineageOS build guide for `gale` recommends:
- x86_64 host
- Linux (the guide recommends Ubuntu LTS)
- 64 GB RAM for LineageOS 21 and newer
- approximately 400 GB storage
- reliable internet and power

The tested free Colab runtime in this project had 2 CPU cores, approximately 12.7 GB RAM, and 107.62 GB total disk. It is unsuitable for a full build. Do not attempt a full `repo sync` there.

Only proceed when a genuinely free host meeting the requirements is available. No paid service is authorized.

## Stage 2 — Upstream source baseline

Official device build guide:
https://wiki.lineageos.org/devices/gale/build/

Officially supported branch listed by the guide: `lineage-24.0`.

Expected upstream sequence, to be run only on a suitable host:

```bash
mkdir -p ~/bin ~/android/lineage
curl https://storage.googleapis.com/git-repo-downloads/repo > ~/bin/repo
chmod a+x ~/bin/repo
export PATH="$HOME/bin:$PATH"
cd ~/android/lineage
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs --no-clone-bundle
repo sync
source build/envsetup.sh
breakfast gale
```

The official guide notes that device-specific proprietary blobs may be required before the build can proceed. Follow its exact blob-extraction instructions for the matching device and branch; do not substitute blobs from a different model or firmware.

## Stage 3 — First clean build

On the supported host, follow the official guide's build command:

```bash
croot
brunch gale
```

Do not add branding, kernel patches, overlays, or performance tweaks until this baseline completes successfully.

## Stage 4 — GaleOS customization

After the clean baseline:
- Add GaleOS product branding and boot animation.
- Make one small, reviewable change at a time.
- Avoid aggressive CPU/GPU, thermal, memory, or charging tweaks.
- Preserve SELinux enforcing and verified boot/security behavior where supported.
- Keep a changelog and record every source commit used.

## Stage 5 — Validation

Test at minimum:
- Boot, reboot, recovery, encryption and data access
- SIM, calls, SMS, mobile data and VoLTE where supported
- Wi-Fi, Bluetooth, GPS and hotspot
- Rear/front cameras, flash, microphone and speakers
- Fingerprint, proximity, light and accelerometer sensors
- Charging, battery reporting, idle drain and thermal behavior
- OTA/update behavior and recovery from a failed update

Record known issues; do not label a build stable while critical hardware is untested.

## Stage 6 — Release hygiene

For every test release:
- Record exact source manifest/commit and build date.
- Publish SHA-256 checksums.
- Include exact supported model/variant and firmware prerequisites.
- Include installation and recovery instructions.
- Clearly label experimental builds.
- Never recommend flashing without a verified backup and a tested recovery path.

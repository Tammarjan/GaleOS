# Free build-host assessment

Checked against current official documentation on 2026-11-30.

## Official LineageOS requirements for gale

The official Redmi 13C build guide lists:
- x86_64 Linux, macOS, or Windows host (Ubuntu is recommended)
- 64 GB RAM for LineageOS 21 and newer
- 400 GB storage for LineageOS 21 and newer
- Official branch: `lineage-24.0`

Source: https://wiki.lineageos.org/devices/gale/build/

## Tested Google Colab free session

The user's Colab session reported:
- 2 CPU cores
- 13,286,924 kB RAM (about 12.7 GiB)
- 107.62 GB total storage

Conclusion: insufficient for a full supported LineageOS build. Do not run `repo sync` or `brunch gale` in this session.

## GitHub-hosted standard runners

For public repositories, standard GitHub-hosted runners are currently free and unlimited. The standard Ubuntu runner provides:
- 4 CPU cores
- 16 GB RAM
- 14 GB SSD

Source: https://docs.github.com/en/actions/how-tos/write-workflows/choose-where-workflows-run/choose-the-runner-for-a-job

Conclusion: RAM and especially disk are insufficient for a full LineageOS build. GitHub Actions in this repository is therefore configured only for lightweight project/documentation validation, not ROM compilation.

## Free-only decision

No paid runner, cloud VM, trial requiring a payment method, or subscription is authorized for this project. Full compilation remains blocked until a genuinely free host meeting the official requirements is available.

Potential future paths may include a personally owned Linux workstation/server or a legitimate free research/education compute allocation, if the user independently qualifies. Availability must be verified; do not assume it exists.

## Safety gate

Never start a full source sync on an undersized runner. Never flash a generated image until the exact device variant, firmware prerequisite, recovery compatibility, checksums, and backup/recovery plan are verified.

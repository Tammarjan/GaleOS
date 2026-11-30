# Free build-host assessment

Checked on 2026-11-30. This document records feasibility, not a promise that any free service will allocate a machine.

## Required build host

For the official Redmi 13C `gale` LineageOS 24.0 build, use a 64-bit x86_64 Linux host. The official device build guide recommends at least 64 GB RAM and 400 GB free storage for LineageOS 21 and newer.

Official guide: https://wiki.lineageos.org/devices/gale/build/

## Free services assessed

### Google Colab free

A real session tested for this project reported 2 CPU cores, about 12.7 GiB RAM and 107.62 GB total storage. This is below the recommended build resources.

Google also states that free resources are dynamic, not guaranteed, and free sessions can run for at most 12 hours depending on availability and usage.

Official limits: https://research.google.com/colaboratory/faq.html

**Decision:** not suitable for a complete build. Do not start `repo sync` or `brunch gale` there.

### GitHub-hosted public runners

GitHub's current standard public Ubuntu runner provides 4 CPU cores, 16 GB RAM and 14 GB SSD. Public repository standard runners are free, but the storage and RAM are insufficient.

Official documentation: https://docs.github.com/en/actions/how-tos/write-workflows/choose-where-workflows-run/choose-the-runner-for-a-job

**Decision:** use Actions for linting, documentation checks and small scripts only—not Android ROM compilation.

### Oracle Cloud Always Free

Oracle's official Always Free allowance currently provides up to 2 OCPUs and 12 GB RAM on Ampere A1, with 200 GB total block-volume storage. This is ARM-based, below the RAM and disk recommendations, and not the x86_64 host specified for this device build.

Official resources: https://docs.oracle.com/en-us/iaas/Content/FreeTier/freetier_topic-Always_Free_Resources.htm

**Decision:** not suitable for this build. Do not sign up expecting it to compile GaleOS.

### Kaggle notebooks

Recent independent measurements report around 30 GiB RAM and about 19.5 GiB usable working storage, with session time limits. Even if those figures are available on an account, storage is far below the required amount and sessions are temporary.

Reference: https://aimultiple.com/free-cloud-gpu

**Decision:** not suitable for a complete LineageOS source checkout and build.

## Project decision: free-only

No paid runner, cloud VM, trial requiring a payment method, or subscription is authorized. Do not use a credit card or upgrade an account for this project.

At present, no verified, genuinely free hosted option has been found that meets the official architecture, RAM and storage requirements. Full compilation is therefore blocked until a suitable free x86_64 Linux host becomes available.

Possible future routes:
- a personally owned x86_64 Linux workstation/server with sufficient RAM and disk;
- a legitimate research or education compute allocation, if the user independently qualifies and its terms permit Android OS compilation.

Do not assume either option is available.

## Repository automation status

The lightweight GitHub Actions workflow at `.github/workflows/project-validation.yml` now passes. It checks that the core project documents exist and are non-empty. It does not compile Android.

Latest successful validation run: https://github.com/Tammarjan/GaleOS/actions

## Safety gate

Never start a full source sync on an undersized runner. Never publish an unverified image as stable. Never flash a generated image until the exact device variant, firmware prerequisite, recovery compatibility, checksums, installation steps and recovery plan have all been verified.

# Device audit

This is a read-only information-gathering step for the Redmi 13C 4G before any ROM build or installation planning.

## Run on the phone

The user can download `tools/device-audit.sh` from this repository and run it in Termux:

```bash
bash device-audit.sh
```

If partition names are not visible, rerun with root only if the user is comfortable:

```bash
su -c 'bash /sdcard/Download/device-audit.sh'
```

The script reads Android properties, kernel/ABI details, memory, storage, and partition names. It does not read partition contents or modify the phone.

## Privacy before sharing output

Review the output before posting it publicly. The script intentionally does not collect IMEI, serial number, phone number, account identifiers, or file contents. The build fingerprint and firmware version can still identify the installed software release.

## What must be confirmed

- Exact model and regional variant
- Device codename and board
- Current MIUI build / firmware version
- Android version and SDK
- ABI and kernel
- Visible partition names

Do not flash firmware or recovery based only on this audit. Compare results with the current official LineageOS device guide and installation requirements first.

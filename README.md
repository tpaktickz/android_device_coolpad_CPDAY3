# Coolpad CPDAY3 (MT6768) — LineageOS 18.1 bring-up

Unofficial LineageOS 18.1 (Android 11) device tree for the Coolpad CPDAY3
(MT6769V/CB, platform mt6768, project k69v1_64).

## Status

- Boots to LineageOS 18.1 (`sys.boot_completed=1`), SELinux currently permissive.
- Working: display (540x1200 @ 240dpi), touch (stock DTBO), Wi-Fi, dual cameras,
  sensors, audio playback, fingerprint HAL, USB/adb, MTP.
- WIP: telephony voice / VoLTE (stock MTK `ImsService` is installed and binds,
  but the process still needs `libmtk_vt_wrapper` / `libvcodec_cap` and related
  vendor libraries), SELinux enforcing.
- Recovery: the stock boot partition is used as recovery (TWRP). Do **not**
  overwrite it with the LineageOS boot image. The stock boot image with TWRP
  is backed up in `state/artifacts/` of the build workspace.

## Building

```sh
source build/envsetup.sh
lunch lineage_CPDAY3-userdebug
m -j16 systemimage productimage
```

The tree uses a prebuilt kernel (`prebuilt/Image.gz`, built from
`tpaktickz/android_kernel_coolpad_CPDAY3`) and the stock dt_table
(`prebuilt/dtb/mt6768.dtb`). The stock vendor partition is kept; only
`system` and `product` are flashed.

## Layout

- `BoardConfig.mk` — partitions, prebuilt kernel/dtb, dynamic partitions.
- `device.mk` / `lineage_CPDAY3.mk` — product configuration.
- `rootdir/fstab.mt6768` — first-stage fstab (AVB flags removed).
- `overlay/` — telephony/framework config overlays.
- `prebuilt/` — kernel, dtb, stock MTK IMS assets.

## Notes

- The vendor partition has been modified for bring-up: vendor sepolicy
  `genfscon` rules were replaced by one `proc_ged` definition, VNDK/ICU/xml2
  libraries were added, and the ext4 filesystem was grown to 512 MiB.
  See `tpaktickz/android_vendor_coolpad_CPDAY3`.
- `androidboot.selinux=permissive` is currently required because the
  stock vendor policy does not match the LineageOS system policy.

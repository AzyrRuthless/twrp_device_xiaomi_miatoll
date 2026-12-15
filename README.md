# Experimental TWRP 16.0 (`TWRP-Test` / LVGL `gui2`) Device Tree for Xiaomi `miatoll`

Experimental TWRP 16.0 device tree targeting [`TWRP-Test`](https://github.com/TWRP-Test/platform_manifest_twrp_aosp) (`twrp-16.0` / LVGL `gui2`) for Xiaomi Snapdragon 720G (`SM6250` / `SM7125`) devices:
- **Redmi Note 9S / Redmi Note 9 Pro (India) / Redmi Note 10 Lite** (`curtana`)
- **Redmi Note 9 Pro (Global)** (`joyeuse`)
- **Redmi Note 9 Pro Max** (`excalibur`)
- **POCO M2 Pro** (`gram`)

## Sources & Provenance
- **Kernel**: Prebuilt clean `Image.gz`, `dtb.img` (`cust-atoll-ab.dtb`), and `dtbo.img` compiled from `kernel_xiaomi_sm6250` (`vendor/xiaomi/miatoll_defconfig`, Kinesis r8.2 without KernelSU / NoMount). See `prebuilt/KERNEL_INFO.txt`.
- **Device & Vendor Reference**: Derived from [`mi-atoll/device_xiaomi_miatoll`](https://github.com/mi-atoll/device_xiaomi_miatoll) (`17-volt`) and [`mi-atoll/vendor_xiaomi_miatoll`](https://github.com/mi-atoll/vendor_xiaomi_miatoll) (`17`) for partition layout, `ueventd.qcom.rc`, touchscreen/haptic firmware, FunctionFS MTP/ADB/fastbootd USB init, and QSEE/Keymaster 4.1/Gatekeeper 1.0 decryption blobs.
- **Encryption**: Defaults to FBEv2 `inlinecrypt` (matching `mi-atoll` `17-volt`), with `wrappedkey-fix.sh` auto-switching to `recovery-fbev2-wrap0.fstab` if the installed ROM uses `wrappedkey_v0`.

## Building via GitHub Actions
1. Push this repository to GitHub on branch `twrp-16.0`.
2. Open **Actions** -> **Build TWRP 16.0 (TWRP-Test - miatoll)** -> **Run workflow**.
3. Optional secrets for Telegram notifications: `TELEGRAM_BOT_TOKEN`, `TELEGRAM_CHAT_ID`.

## Building Locally (`TWRP-Test` `twrp-16.0`)
```bash
mkdir -p ~/twrp-16.0 && cd ~/twrp-16.0
repo init --depth=1 -u https://github.com/TWRP-Test/platform_manifest_twrp_aosp.git -b twrp-16.0
repo sync -c -j8 --force-sync --no-clone-bundle --no-tags

git clone <this-repo-url> -b twrp-16.0 ~/twrp-16.0/device/xiaomi/miatoll
git clone --depth=1 -b lineage-23.2 https://github.com/LineageOS/android_vendor_qcom_opensource_vibrator.git ~/twrp-16.0/vendor/qcom/opensource/vibrator

export ALLOW_MISSING_DEPENDENCIES=true
export LC_ALL="C.UTF-8"
source build/envsetup.sh
lunch twrp_miatoll-bp2a-eng || lunch twrp_miatoll
mka adbd recoveryimage
```

## Flashing
```bash
fastboot flash recovery TWRP-16.0-miatoll-*.img
fastboot reboot recovery
```

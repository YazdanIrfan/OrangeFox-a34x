# OrangeFox Recovery Device Tree for Samsung Galaxy A34 5G (`a34x`)

Based on the official [TeamWin/android_device_samsung_a34x](https://github.com/TeamWin/android_device_samsung_a34x) (`android-12.1`) device tree, adapted for **OrangeFox Recovery R12.0 (`fox_12.1`)**.

## Device Specifications

| Feature | Specification |
| ---: | :--- |
| Chipset | MediaTek Dimensity 1080 (`mt6877`) |
| CPU | Octa-core (2×2.6 GHz Cortex-A78 & 6×2.0 GHz Cortex-A55) |
| GPU | Mali-G68 MC4 |
| Memory | 6GB / 8GB RAM (LPDDR4X) |
| Storage | 128GB / 256GB (UFS 2.2) + MicroSD |
| Display | 6.6", 1080×2340 pixels, Super AMOLED, 120Hz |
| Prebuilt Kernel | `6.6.82-android15-8-abA346BXXUBEYI7-4k` (Samsung `A346BXXUBEYI7`) |

## Kernel Source

Available at [Samsung Open Source (`A346BXXUBEYI7`)](https://opensource.samsung.com/uploadSearch?searchValue=A346BXXUBEYI7).

## Current Status & Notes

* **OrangeFox Branch:** Targets `fox_12.1` (R12.0).
* **Working / Configured:** Prebuilt EYI7 kernel/DTB/DTBO + 205 kernel modules, dynamic partitions (`erofs`), AVB signing + `avb_digest_patch.py`, stock recovery overwrite prevention (`postrecoveryboot.sh`), USB ConfigFS (ADB/MTP/fastbootd) + `usb_otg_switcher`, and Odin `.tar` + `.zip` packaging.
* **Data Decryption:** `TW_INCLUDE_CRYPTO := false` — FBE `/data` decryption is **not** enabled (proprietary Samsung `mdfpp` / `sakv2,gak,rkp` KeyMint/Gatekeeper). Use MicroSD, USB-OTG, or `adb sideload` for flashing, or format `/data`.
* **Image Size:** Recovery partition size is 64 MiB (`67108864` bytes). If future builds exceed 64 MiB, you can safely enable `FOX_COMPRESS_EXECUTABLES=1` / `FOX_DELETE_AROMAFM=1` or prune unused non-`mt6877` `gt9896s_*` firmware blobs under `recovery/root/vendor/firmware/`.

## How to Build

### Option 1: GitHub Actions (Recommended if building in the cloud)
This repository includes `.github/workflows/build.yml`. Push this tree to GitHub, open the **Actions** tab, select **Build OrangeFox Recovery**, and run the workflow with your desired `OF_MAINTAINER` and `FOX_BUILD_TYPE`.

### Option 2: Local Linux Build (`fox_12.1`)

1. Sync the OrangeFox `fox_12.1` manifest using the official sync script:
```bash
mkdir -p ~/OrangeFox_sync && cd ~/OrangeFox_sync
git clone https://gitlab.com/OrangeFox/sync.git -b master
cd sync
./orangefox_sync.sh --branch 12.1 --path ~/OrangeFox/fox_12.1
```

2. Copy or clone this device tree into `device/samsung/a34x` inside `~/OrangeFox/fox_12.1`.

3. Build:
```bash
cd ~/OrangeFox/fox_12.1
export ALLOW_MISSING_DEPENDENCIES=true
export OF_MAINTAINER="YourName"
export FOX_BUILD_TYPE="Unofficial"
source build/envsetup.sh
lunch twrp_a34x-eng
mka adbd recoveryimage
```

Build outputs (`OrangeFox-*.zip`, `OrangeFox-*.img`, and `OrangeFox-*.img.tar` for Odin) will be in `out/target/product/a34x/`.

## Credits & Contributors
* [TeamWin](https://github.com/TeamWin/android_device_samsung_a34x) — base `a34x` device tree
* [OrangeFox Recovery Project](https://gitlab.com/OrangeFox) — OrangeFox R12.0 recovery & build system
* [Fede2782](https://github.com/Fede2782), [SavedByLight](https://github.com/SavedByLight), [ravindu644](https://github.com/ravindu644) (USB OTG switcher), [ChrolloUTA](https://github.com/ChrolloUTA)

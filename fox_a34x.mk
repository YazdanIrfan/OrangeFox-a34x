#
# Copyright (C) 2025 The Android Open Source Project
# Copyright (C) 2025 The OrangeFox Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Maintainer & build metadata (override via environment or CI inputs)
OF_MAINTAINER ?= Unofficial
FOX_BUILD_TYPE ?= Unofficial

# Device & partition layout
FOX_TARGET_DEVICES ?= a34x
TARGET_OTA_ASSERT_DEVICE := a34x
FOX_SAMSUNG_DEVICE := 1
# NOTE: Do NOT enable FOX_USE_SAMSUNG_SPECIAL=1 here; mkbootimg.mk already appends
# SEANDROIDENFORCE prior to AVB signing and avb_digest_patch.py.
OF_DEVICE_WITHOUT_PERSIST := 1

FOX_RECOVERY_INSTALL_PARTITION := /dev/block/by-name/recovery
FOX_RECOVERY_SYSTEM_PARTITION := /dev/block/mapper/system
FOX_RECOVERY_VENDOR_PARTITION := /dev/block/mapper/vendor
FOX_RECOVERY_BOOT_PARTITION := /dev/block/by-name/boot
FOX_RECOVERY_VENDOR_BOOT_PARTITION := /dev/block/by-name/vendor_boot

# Display & cutout geometry (Samsung Galaxy A34 5G: 1080x2340 Infinity-U)
OF_SCREEN_H := 2340
OF_STATUS_H := 88
OF_STATUS_INDENT_LEFT := 48
OF_STATUS_INDENT_RIGHT := 48
OF_CLOCK_POS := 0
OF_HIDE_NOTCH := 0
OF_ALLOW_DISABLE_NAVBAR := 1

# Hardware & feature toggles
OF_USE_GREEN_LED := 0
OF_FLASHLIGHT_ENABLE := 0
OF_TWRP_COMPATIBILITY_MODE := 1
OF_DISABLE_MIUI_SPECIFIC_FEATURES := 1
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1
OF_NO_ADDITIONAL_MIUI_PROPS_CHECK := 1
OF_USE_LEGACY_BATTERY_SERVICES := 1
OF_FORCE_PREBUILT_KERNEL := 1
OF_ENABLE_ALL_PARTITION_TOOLS := 1

# Quick backup list (excluding encrypted /data since TW_INCLUDE_CRYPTO is false)
OF_QUICK_BACKUP_LIST := /boot;/dtbo;/init_boot;/vendor_boot;/efs;/sec_efs;

# Tools & addons
FOX_USE_BASH_SHELL := 1
FOX_ASH_IS_BASH := 1
FOX_USE_TAR_BINARY := 1
FOX_USE_XZ_UTILS := 1
FOX_USE_ZSTD_BINARY := 1
FOX_USE_LZ4_BINARY := 1
FOX_USE_GREP_BINARY := 1
FOX_USE_SED_BINARY := 1
FOX_USE_DATE_BINARY := 1
FOX_USE_NANO_EDITOR := 1
FOX_ENABLE_APP_MANAGER := 1

# Optional size-reduction / versioning toggles (uncomment if needed):
# FOX_MAINTAINER_PATCH_VERSION := 1
# FOX_COMPRESS_EXECUTABLES := 1
# FOX_DELETE_AROMAFM := 1

#
# Copyright (C) 2025 The Android Open Source Project
# Copyright (C) 2025 The OrangeFox Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

FDEVICE="a34x"

fox_get_target_device() {
	local chkdev
	chkdev=$(echo "$BASH_SOURCE" | grep -w "$FDEVICE")
	if [ -n "$chkdev" ]; then
		FOX_BUILD_DEVICE="$FDEVICE"
	else
		chkdev=$(set | grep BASH_ARGV | grep -w "$FDEVICE")
		[ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
	fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
	fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
	export ALLOW_MISSING_DEPENDENCIES=true

	# Maintainer & build metadata (allow caller/CI overrides)
	export OF_MAINTAINER="${OF_MAINTAINER:-Unofficial}"
	export FOX_BUILD_TYPE="${FOX_BUILD_TYPE:-Unofficial}"

	# Device & partition layout
	export FOX_TARGET_DEVICES="a34x"
	export FOX_SAMSUNG_DEVICE=1
	export OF_DEVICE_WITHOUT_PERSIST=1
	export FOX_RECOVERY_INSTALL_PARTITION="/dev/block/by-name/recovery"
	export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
	export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"
	export FOX_RECOVERY_BOOT_PARTITION="/dev/block/by-name/boot"
	export FOX_RECOVERY_VENDOR_BOOT_PARTITION="/dev/block/by-name/vendor_boot"

	# Display & cutout geometry (1080x2340 Infinity-U)
	export OF_SCREEN_H=2340
	export OF_STATUS_H=88
	export OF_STATUS_INDENT_LEFT=48
	export OF_STATUS_INDENT_RIGHT=48
	export OF_CLOCK_POS=0
	export OF_HIDE_NOTCH=0
	export OF_ALLOW_DISABLE_NAVBAR=1

	# Hardware & feature toggles
	export OF_USE_GREEN_LED=0
	export OF_FLASHLIGHT_ENABLE=0
	export OF_TWRP_COMPATIBILITY_MODE=1
	export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
	export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
	export OF_NO_ADDITIONAL_MIUI_PROPS_CHECK=1
	export OF_USE_LEGACY_BATTERY_SERVICES=1
	export OF_FORCE_PREBUILT_KERNEL=1
	export OF_ENABLE_ALL_PARTITION_TOOLS=1
	export OF_QUICK_BACKUP_LIST="/boot;/dtbo;/init_boot;/vendor_boot;/efs;/sec_efs;"

	# Tools & addons
	export FOX_USE_BASH_SHELL=1
	export FOX_ASH_IS_BASH=1
	export FOX_USE_TAR_BINARY=1
	export FOX_USE_XZ_UTILS=1
	export FOX_USE_ZSTD_BINARY=1
	export FOX_USE_LZ4_BINARY=1
	export FOX_USE_GREP_BINARY=1
	export FOX_USE_SED_BINARY=1
	export FOX_USE_DATE_BINARY=1
	export FOX_USE_NANO_EDITOR=1
	export FOX_ENABLE_APP_MANAGER=1

	# Set default built-in theme to AMOLED Black
	local fox_top
	fox_top="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." 2>/dev/null && pwd)"
	if [ -f "${fox_top}/bootable/recovery/gui/theme/portrait_hdpi/themes/styles/Black.xml" ]; then
		cp -f "${fox_top}/bootable/recovery/gui/theme/portrait_hdpi/themes/styles/Black.xml" \
			"${fox_top}/bootable/recovery/gui/theme/portrait_hdpi/themes/style.xml"
	fi
fi

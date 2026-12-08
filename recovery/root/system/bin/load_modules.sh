#!/system/bin/sh

# Load recovery kernel modules early (UFS, USB mtu3, TEE tzdev, display, etc.)
# so /dev/block/by-name/*, /sys/class/udc/11201000.usb0, and /dev/tzdev exist
# before on post-fs (/efs mount) and on boot (USB/ADB gadget bring-up).
if [ -f /lib/modules/modules.load.recovery ]; then
    while IFS= read -r mod || [ -n "$mod" ]; do
        case "$mod" in
            ""|\#*) continue ;;
        esac
        if [ -f "/lib/modules/$mod" ]; then
            insmod "/lib/modules/$mod" 2>/dev/null
        fi
    done < /lib/modules/modules.load.recovery
fi

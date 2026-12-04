#!/sbin/sh

# Wait for recovery's Process_Fstab to map the logical vendor partition,
# then expose /vendor/tee from stock vendor so TEEGRIS/KeyMint/Gatekeeper
# can load their Trusted Applications.

if [ -d /vendor/tee ] && [ -n "$(ls -A /vendor/tee 2>/dev/null)" ]; then
    setprop vendor.tee.ready 1
    exit 0
fi

count=0
while [ ! -b /dev/block/mapper/vendor ] && [ "$count" -lt 30 ]; do
    sleep 0.5
    count=$((count + 1))
done

if [ ! -b /dev/block/mapper/vendor ]; then
    echo "E:prep_tee: /dev/block/mapper/vendor not found" >> /tmp/recovery.log
    setprop vendor.tee.ready 0
    exit 1
fi

mkdir -p /mnt/vendor_ro
if mount -o ro /dev/block/mapper/vendor /mnt/vendor_ro; then
    if [ -d /mnt/vendor_ro/tee ]; then
        rm -rf /vendor/tee
        ln -s /mnt/vendor_ro/tee /vendor/tee
        setprop vendor.tee.ready 1
        exit 0
    else
        echo "E:prep_tee: /mnt/vendor_ro/tee not found" >> /tmp/recovery.log
        umount /mnt/vendor_ro 2>/dev/null
    fi
else
    echo "E:prep_tee: failed to mount /dev/block/mapper/vendor" >> /tmp/recovery.log
fi

setprop vendor.tee.ready 0
exit 1

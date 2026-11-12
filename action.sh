#!/system/bin/sh
echo "- Flushing writes to storage..."
sync
sleep 2
sync
echo "- Synced. Rebooting..."
sleep 1
/system/bin/svc power reboot || /system/bin/reboot

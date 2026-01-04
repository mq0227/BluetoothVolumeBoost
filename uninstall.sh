#!/system/bin/sh
# BluetoothVolumeBoost - uninstall.sh
# Clean up on module removal

MODDIR=${0%/*}

# Remove debug logs
rm -f "$MODDIR/debug-pfsd.log"
rm -f "$MODDIR/debug-service.log"

# Note: The overlay files will be automatically removed by KernelSU
# Audio services will use original volume tables after reboot

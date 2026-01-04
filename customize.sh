#!/system/bin/sh
# BluetoothVolumeBoost - customize.sh
# Installation script for KernelSU

# Print module info
ui_print "========================================"
ui_print " Bluetooth Volume Boost v1.2"
ui_print " +20dB boost + 192kHz High-Res Audio"
ui_print "========================================"
ui_print ""

# Check if KernelSU
if [ "$KSU" = "true" ]; then
    ui_print "- KernelSU detected: $KSU_VER ($KSU_VER_CODE)"
else
    ui_print "- Magisk detected: $MAGISK_VER ($MAGISK_VER_CODE)"
fi
ui_print ""

# Create vendor symlink for KernelSU compatibility
ui_print "- Creating vendor symlink..."
ln -sf ./system/vendor $MODPATH/vendor

# Set permissions
ui_print "- Setting permissions..."
set_perm_recursive $MODPATH 0 0 0755 0644
set_perm_recursive $MODPATH/system/vendor 0 2000 0755 0644

# Info
ui_print ""
ui_print "- Volume Boost (+20dB):"
ui_print "  * Bluetooth A2DP (music)"
ui_print "  * Bluetooth SCO (calls)"
ui_print "  * USB/External audio"
ui_print "  * Speaker: unchanged"
ui_print ""
ui_print "- High-Res Audio (192kHz):"
ui_print "  * AudioFlinger: 192kHz"
ui_print "  * Resampler: VHQ (194dB stopband)"
ui_print "  * BT A2DP: up to 192kHz"
ui_print "  * USB DAC: up to 384kHz"
ui_print ""
ui_print "- Supported BT Codecs (192kHz):"
ui_print "  * LHDC v5: 192kHz/24bit"
ui_print "  * LDAC: 96kHz/24bit"
ui_print "  * aptX Adaptive: 96kHz/24bit"
ui_print "  * aptX HD: 48kHz/24bit"
ui_print "  * SBC/AAC/aptX: 48kHz"
ui_print ""
ui_print "- Please reboot to apply changes"
ui_print "========================================"

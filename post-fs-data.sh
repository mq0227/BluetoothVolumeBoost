#!/system/bin/sh
# BluetoothVolumeBoost - post-fs-data.sh
# Set correct permissions and SELinux context for vendor files

MODDIR=${0%/*}

# Log for debugging
exec 2>$MODDIR/debug-pfsd.log
set -x

# Set permissions for vendor files
if [ -d "$MODDIR/system/vendor/etc" ]; then
    chown -R 0:2000 "$MODDIR/system/vendor"
    chmod 644 "$MODDIR/system/vendor/etc/"*.xml
    
    # Set SELinux context for Android 8.0+
    API=$(getprop ro.build.version.sdk)
    if [ "$API" -ge 26 ]; then
        chcon -R u:object_r:vendor_configs_file:s0 "$MODDIR/system/vendor/etc"
    fi
fi

# Disable LowPerfMode (auto-gain that amplifies noise at low volume)
# Use resetprop to override read-only property
resetprop ro.vendor.feature.feature_redmagic_audio_low_perf_mode false

# Log completion
echo "BluetoothVolumeBoost: post-fs-data completed at $(date)"

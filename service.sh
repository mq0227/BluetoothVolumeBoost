#!/system/bin/sh
# BluetoothVolumeBoost - service.sh
# Restart audio services to apply new volume configuration

MODDIR=${0%/*}

# Log for debugging
exec 2>$MODDIR/debug-service.log
set -x

# Wait for system to be ready
sleep 5

# Get Android API level
API=$(getprop ro.build.version.sdk)

# Restart audio server to apply new volume tables
if [ "$API" -ge 24 ]; then
    # Android 7.0+ uses audioserver
    killall audioserver 2>/dev/null
else
    # Older Android uses mediaserver
    killall mediaserver 2>/dev/null
fi

# Also restart Bluetooth audio service if needed
killall android.hardware.bluetooth.audio@2.1-service 2>/dev/null
killall android.hardware.bluetooth.audio-service.default 2>/dev/null

# Log completion
echo "BluetoothVolumeBoost: service.sh completed at $(date)"
echo "Audio services restarted to apply +20dB Bluetooth volume boost"

#!/bin/bash

# Get connected Bluetooth device battery level
# Tries to find AirPods, headphones, or other connected devices

BATTERY=""
DEVICE_NAME=""

# Check for connected Bluetooth devices with battery info
while IFS= read -r line; do
  if [[ "$line" =~ "Battery Level" ]]; then
    BATTERY=$(echo "$line" | grep -oE '[0-9]+')
  fi
  if [[ "$line" =~ "Name:" ]]; then
    DEVICE_NAME=$(echo "$line" | sed 's/.*Name: //')
  fi
done < <(system_profiler SPBluetoothDataType 2>/dev/null)

# Alternative: use ioreg for AirPods
if [ -z "$BATTERY" ]; then
  BATTERY=$(ioreg -r -c AppleDeviceManagementHIDEventService 2>/dev/null | grep -i "BatteryPercent" | head -1 | awk '{print $NF}')
fi

if [ -n "$BATTERY" ] && [ "$BATTERY" -gt 0 ] 2>/dev/null; then
  sketchybar --set "$NAME" label="${BATTERY}%" icon="󰥰" drawing=on
else
  sketchybar --set "$NAME" drawing=off
fi

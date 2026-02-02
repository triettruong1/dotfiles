#!/bin/sh

# Format: "Sun 08. Jan 14:22"
sketchybar --set "$NAME" label="$(date '+%a %d. %b %H:%M')"

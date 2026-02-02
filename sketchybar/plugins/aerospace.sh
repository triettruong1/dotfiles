#!/bin/bash

# This workspace's ID is passed as $1
WORKSPACE_ID="$1"

# Check if this workspace has windows
apps=$(aerospace list-windows --workspace "$WORKSPACE_ID" 2>/dev/null)

if [ -n "$apps" ]; then
  if [ "$WORKSPACE_ID" = "$FOCUSED_WORKSPACE" ]; then
    # Focused: wider pill, white background
    sketchybar --animate tanh 8 --set "$NAME" \
      drawing=on \
      icon="" \
      icon.padding_left=20 \
      icon.padding_right=20 \
      background.drawing=on \
      background.color=0xffffffff \
      background.corner_radius=8 \
      background.height=12 \
      background.border_width=0 \
      background.border_color=0xffffffff
  else
    # Unfocused: small circle, subtle transparent
    sketchybar --animate tanh 8 --set "$NAME" \
      drawing=on \
      icon="" \
      icon.padding_left=6 \
      icon.padding_right=6 \
      background.drawing=on \
      background.color=0x40ffffff \
      background.corner_radius=6 \
      background.height=12 \
      background.border_width=0 \
      background.border_color=0x00000000
  fi
else
  sketchybar --set "$NAME" drawing=off
fi

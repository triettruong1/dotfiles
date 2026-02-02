#!/bin/bash

# Initial workspace state - runs once at startup
# Sets up the cutout holes style

FOCUSED=$(aerospace list-workspaces --focused)

for sid in $(aerospace list-workspaces --monitor all); do
  apps=$(aerospace list-windows --workspace "$sid" 2>/dev/null)

  if [ -n "$apps" ]; then
    if [ "$sid" = "$FOCUSED" ]; then
      # Focused: wider pill, white background
      sketchybar --set space.$sid \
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
      sketchybar --set space.$sid \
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
    sketchybar --set space.$sid drawing=off
  fi
done

#!/bin/bash

# Handle workspace change - update all workspace displays

source "$CONFIG_DIR/colors.sh"

# Helper function to get app icons for a workspace
get_app_icons() {
  local workspace=$1
  local apps=$(aerospace list-windows --workspace "$workspace" | awk -F'|' '{gsub(/^ *| *$/, "", $2); print $2}')
  local icon_strip=""

  if [ "${apps}" != "" ]; then
    while read -r app; do
      icon_strip+=" $($CONFIG_DIR/items/icon_map_fn.sh "$app")"
    done <<< "${apps}"
  fi
  echo "$icon_strip"
}

if [[ "$SENDER" = "aerospace_workspace_change" || "$SENDER" = "space_windows_change" || "$SENDER" = "front_app_switched" ]]; then
  FOCUSED=$(aerospace list-workspaces --focused)

  for sid in $(aerospace list-workspaces --monitor all); do
    apps=$(aerospace list-windows --workspace "$sid" | awk -F'|' '{gsub(/^ *| *$/, "", $2); print $2}')

    if [ "${apps}" != "" ]; then
      icon_strip=$(get_app_icons "$sid")
      if [ "$sid" = "$FOCUSED" ]; then
        # Focused workspace with windows - highlighted
        sketchybar --animate tanh 15 --set space.$sid \
          label="$icon_strip" \
          label.drawing=on \
          drawing=on \
          background.drawing=on \
          background.color=0x50ffffff
      else
        # Unfocused workspace with windows
        sketchybar --animate tanh 15 --set space.$sid \
          label="$icon_strip" \
          label.drawing=on \
          drawing=on \
          background.drawing=off
      fi
    else
      # Empty workspace - hide
      sketchybar --animate tanh 15 --set space.$sid \
        label="" \
        label.drawing=off \
        drawing=off
    fi
  done
fi


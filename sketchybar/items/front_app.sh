#!/bin/bash

sketchybar --add item front_app left \
           --set front_app       background.color=0x00000000 \
                                 icon.color=0xffffffff \
                                 label.color=0xffffffff \
                                 icon.font="sketchybar-app-font:Regular:16.0" \
                                 icon.padding_left=6 \
                                 label.padding_right=8 \
                                 script="$CONFIG_DIR/plugins/front_app.sh" \
           --subscribe front_app front_app_switched

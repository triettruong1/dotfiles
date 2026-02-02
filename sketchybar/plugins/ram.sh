#!/bin/bash

# Get RAM usage in GB (matching Activity Monitor's "Memory Used")
# Memory Used = App Memory (Anonymous) + Wired + Compressed

STATS=$(vm_stat)

# Get page size dynamically
PAGE_SIZE=$(echo "$STATS" | head -1 | grep -oE '[0-9]+' | tail -1)

# Parse values (remove trailing periods)
# App Memory = Anonymous pages (not file-backed cache)
PAGES_ANONYMOUS=$(echo "$STATS" | grep "Anonymous pages" | awk '{print $3}' | tr -d '.')
PAGES_WIRED=$(echo "$STATS" | grep "Pages wired down" | awk '{print $4}' | tr -d '.')
PAGES_COMPRESSED=$(echo "$STATS" | grep "Pages occupied by compressor" | awk '{print $5}' | tr -d '.')

# Default to 0 if empty
PAGES_ANONYMOUS=${PAGES_ANONYMOUS:-0}
PAGES_WIRED=${PAGES_WIRED:-0}
PAGES_COMPRESSED=${PAGES_COMPRESSED:-0}

# Memory Used = App Memory + Wired + Compressed
USED_PAGES=$((PAGES_ANONYMOUS + PAGES_WIRED + PAGES_COMPRESSED))
USED_BYTES=$((USED_PAGES * PAGE_SIZE))
USED_GB=$(echo "scale=1; $USED_BYTES / 1073741824" | bc)

sketchybar --set "$NAME" label="${USED_GB}G" icon="󰍛"

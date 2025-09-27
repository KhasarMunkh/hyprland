#!/usr/bin/env bash
INTERNAL="eDP-1"
EXTERNAL="DP-1"

EXT_MODE="2560x1440@99.95Hz"

# Always start by enabling laptop so you never stay black
hyprctl keyword monitor "${INTERNAL},preferred,0x0,1"
hyprctl dispatch dpms on "${INTERNAL}"

# If external is present, switch over
if hyprctl monitors | grep -q "^Monitor ${EXTERNAL} "; then
  hyprctl keyword monitor "${EXTERNAL},${EXT_MODE},0x0,1" || true
  hyprctl dispatch dpms on "${EXTERNAL}"
  sleep 0.15
  hyprctl keyword monitor "${INTERNAL},disable"
  hyprctl dispatch focusmonitor "${EXTERNAL}"
else
  hyprctl dispatch focusmonitor "${INTERNAL}"
fi

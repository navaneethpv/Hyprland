#!/usr/bin/env bash

case "$1" in
    vol)
        wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null | awk '{printf "%.0f\n", $2 * 100}' || echo "50"
        ;;
    bright)
        brightnessctl -m 2>/dev/null | awk -F, '{gsub("%",""); print $4}' || echo "50"
        ;;
    night)
        pgrep -x hyprsunset >/dev/null 2>&1 && echo "on" || echo "off"
        ;;
    dnd)
        if command -v dunstctl >/dev/null 2>&1 && [ "$(dunstctl is-paused 2>/dev/null)" = "true" ]; then
            echo "on"
        else
            echo "off"
        fi
        ;;
esac

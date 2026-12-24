#!/usr/bin/env bash

case "$1" in
    title)
        playerctl metadata title 2>/dev/null | cut -c1-28 || echo "Not Playing"
        ;;
    artist)
        playerctl metadata artist 2>/dev/null | cut -c1-28 || echo "No active media"
        ;;
    status)
        status=$(playerctl status 2>/dev/null || echo "Stopped")
        if [ "$status" = "Playing" ]; then
            echo ""
        else
            echo ""
        fi
        ;;
esac

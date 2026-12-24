#!/usr/bin/env bash

case "$1" in
    greeting)
        hour=$(date +%H)
        if (( 10#$hour < 12 )); then
            echo "Good Morning, ${USER}!"
        elif (( 10#$hour < 17 )); then
            echo "Good Afternoon, ${USER}!"
        else
            echo "Good Evening, ${USER}!"
        fi
        ;;
    cpu)
        awk '/^cpu / {usage=($2+$4)*100/($2+$4+$5); printf "%.0f\n", usage}' /proc/stat
        ;;
    ram)
        free | awk '/Mem:/ {printf "%.0f\n", $3/$2 * 100}'
        ;;
    disk)
        df --output=pcent / 2>/dev/null | tail -n 1 | tr -dc '0-9'; echo
        ;;
    uptime)
        uptime -p | sed 's/up //'
        ;;
    battery)
        cat /sys/class/power_supply/BAT*/capacity 2>/dev/null | head -n 1 || echo "100"
        ;;
esac

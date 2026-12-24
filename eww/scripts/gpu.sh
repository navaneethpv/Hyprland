#!/usr/bin/env bash

case "$1" in
    name)
        if command -v nvidia-smi >/dev/null 2>&1 && nvidia-smi --query-gpu=name --format=csv,noheader >/dev/null 2>&1; then
            nvidia-smi --query-gpu=name --format=csv,noheader | head -n 1 | sed 's/NVIDIA GeForce //'
        else
            echo "Intel Iris/UHD"
        fi
        ;;
    usage)
        if command -v nvidia-smi >/dev/null 2>&1 && nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits >/dev/null 2>&1; then
            nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits | head -n 1 | awk '{printf "%.0f\n", $1}'
        elif [ -f /sys/class/drm/card0/gt_cur_freq_mhz ]; then
            awk '{printf "%.0f\n", $1}' /sys/class/drm/card0/gt_cur_freq_mhz 2>/dev/null || echo "0"
        else
            echo "0"
        fi
        ;;
    temp)
        if command -v nvidia-smi >/dev/null 2>&1 && nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader,nounits >/dev/null 2>&1; then
            nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader,nounits | head -n 1 | awk '{printf "%.0f\n", $1}'
        else
            cat /sys/class/thermal/thermal_zone*/temp 2>/dev/null | head -n 1 | awk '{printf "%.0f\n", $1/1000}' || echo "40"
        fi
        ;;
    vram)
        if command -v nvidia-smi >/dev/null 2>&1 && nvidia-smi --query-gpu=memory.used,memory.total --format=csv,noheader,nounits >/dev/null 2>&1; then
            nvidia-smi --query-gpu=memory.used,memory.total --format=csv,noheader,nounits | head -n 1 | awk -F', ' '{printf "%s/%sM", $1, $2}'
        else
            echo "Shared"
        fi
        ;;
    vram_pct)
        if command -v nvidia-smi >/dev/null 2>&1 && nvidia-smi --query-gpu=memory.used,memory.total --format=csv,noheader,nounits >/dev/null 2>&1; then
            nvidia-smi --query-gpu=memory.used,memory.total --format=csv,noheader,nounits | head -n 1 | awk -F', ' '{if ($2 > 0) printf "%.0f\n", ($1 * 100) / $2; else print "0"}'
        else
            echo "0"
        fi
        ;;
esac

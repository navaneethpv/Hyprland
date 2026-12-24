#!/usr/bin/env bash

case "$1" in
    summary)
        load=$(awk '{print $1}' /proc/loadavg)
        total=$(ps -e --no-headers | wc -l)
        echo "Load: ${load}  •  Tasks: ${total}"
        ;;
    list)
        ps -eo pid=,comm=,%cpu=,%mem= --sort=-%cpu | head -n 14 | awk '
        BEGIN { printf "[" }
        {
            if (NR > 1) printf ","
            gsub(/"/, "\\\"", $2)
            printf "{\"pid\":\"%s\",\"cmd\":\"%s\",\"cpu\":\"%s\",\"mem\":\"%s\"}", $1, $2, $3, $4
        }
        END { printf "]\n" }'
        ;;
esac

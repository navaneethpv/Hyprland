#!/usr/bin/env bash

TODO_FILE="$HOME/.config/eww/todo.txt"

case "$1" in
    ports)
        if command -v ss >/dev/null 2>&1; then
            ports=$(ss -tlnH 2>/dev/null | awk '{print $4}' | grep -oE '[0-9]+$' | sort -nu | grep -E '^(3000|3001|4000|4200|5000|5173|5432|6379|8000|8080|8888|9000)$' | head -n 6 | tr '\n' ' ')
            [ -n "$ports" ] && echo "Ports: $ports" || echo "Ports: None active"
        else
            echo "Ports: N/A"
        fi
        ;;
    docker)
        if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then
            running=$(docker ps -q 2>/dev/null | wc -l)
            echo "Docker: ${running} running"
        else
            echo "Docker: inactive"
        fi
        ;;
    todo)
        if [ -f "$TODO_FILE" ]; then
            head -n 3 "$TODO_FILE"
        else
            echo "No tasks yet"
        fi
        ;;
esac

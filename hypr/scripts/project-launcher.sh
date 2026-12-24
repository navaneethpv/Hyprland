#!/usr/bin/env bash

ROFI_THEME="$HOME/.config/rofi/theme.rasi"
SEARCH_DIRS=("$HOME/Projects" "$HOME/projects" "$HOME/work" "$HOME/dev" "$HOME/code")

projects=("$HOME/dotfiles")
for base in "${SEARCH_DIRS[@]}"; do
    if [ -d "$base" ]; then
        while IFS= read -r dir; do
            projects+=("$dir")
        done < <(find "$base" -mindepth 1 -maxdepth 2 -maxdepth 2 -type d -not -path '*/.*' 2>/dev/null | sort)
    fi
done

selected=$(printf '%s\n' "${projects[@]}" | rofi -dmenu -theme "$ROFI_THEME" -p "Open Project")
[ -z "$selected" ] && exit 0

antigravity-ide "$selected" >/dev/null 2>&1 &
kitty --directory "$selected" >/dev/null 2>&1 &

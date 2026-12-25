#!/usr/bin/env bash

# Preset Theme Switcher for Hyprland, Waybar, Rofi, Kitty, Dunst & Wlogout
set -eo pipefail

ROFI_THEME="$HOME/.config/rofi/theme.rasi"
WAYBAR_CSS="$HOME/.config/waybar/style.css"
KITTY_COLORS="$HOME/.config/kitty/colors.conf"
DUNST_RC="$HOME/.config/dunst/dunstrc"
WLOGOUT_CSS="$HOME/.config/wlogout/style.css"
HYPR_LUA="$HOME/.config/hypr/hyprland.lua"

THEMES="Catppuccin Mocha\nCatppuccin Macchiato\nCatppuccin Frappe\nCatppuccin Latte\nTokyo Night"

choice=$(printf "%b" "$THEMES" | rofi -dmenu -theme "$ROFI_THEME" -p "Theme")
[ -z "$choice" ] && exit 0

case "$choice" in
    "Catppuccin Mocha")
        WB_THEME="catppuccin-mocha.css"
        BG="#11111b" ; SURFACE="#1e1e2e" ; FG="#cdd6f4" ; SUBTEXT="#a6adc8"
        ACCENT="#cba6f7" ; SELECTED="#b4befe" ; INACTIVE="#45475a" ; CRIT="#f38ba8"
        SEL_FG="#11111b" ; BORDER_RGBA="cba6f7ee" ; INACTIVE_RGBA="45475aaa"
        ;;
    "Catppuccin Macchiato")
        WB_THEME="catppuccin-macchiato.css"
        BG="#181926" ; SURFACE="#24273a" ; FG="#cad3f5" ; SUBTEXT="#a5adcb"
        ACCENT="#c6a0f6" ; SELECTED="#b7bdf8" ; INACTIVE="#494d64" ; CRIT="#ed8796"
        SEL_FG="#181926" ; BORDER_RGBA="c6a0f6ee" ; INACTIVE_RGBA="494d64aa"
        ;;
    "Catppuccin Frappe")
        WB_THEME="catppuccin-frappe.css"
        BG="#232634" ; SURFACE="#303446" ; FG="#c6d0f5" ; SUBTEXT="#a5adce"
        ACCENT="#ca9ee6" ; SELECTED="#babbf1" ; INACTIVE="#51576d" ; CRIT="#e78284"
        SEL_FG="#232634" ; BORDER_RGBA="ca9ee6ee" ; INACTIVE_RGBA="51576daa"
        ;;
    "Catppuccin Latte")
        WB_THEME="catppuccin-latte.css"
        BG="#dce0e8" ; SURFACE="#eff1f5" ; FG="#4c4f69" ; SUBTEXT="#6c6f85"
        ACCENT="#8839ef" ; SELECTED="#7287fd" ; INACTIVE="#acb0be" ; CRIT="#d20f39"
        SEL_FG="#eff1f5" ; BORDER_RGBA="8839efee" ; INACTIVE_RGBA="acb0beaa"
        ;;
    "Tokyo Night")
        WB_THEME="tokyo-night.css"
        BG="#13131a" ; SURFACE="#1a1b26" ; FG="#c0caf5" ; SUBTEXT="#9aa5ce"
        ACCENT="#7aa2f7" ; SELECTED="#bb9af7" ; INACTIVE="#414868" ; CRIT="#f7768e"
        SEL_FG="#13131a" ; BORDER_RGBA="7aa2f7ee" ; INACTIVE_RGBA="414868aa"
        ;;
    *)
        exit 1
        ;;
esac

# 1. Waybar theme
if [ -f "$WAYBAR_CSS" ]; then
    sed -i -E "s|@import \"styles/themes/[^\"]+\";|@import \"styles/themes/${WB_THEME}\";|" "$WAYBAR_CSS"
    pkill -SIGUSR2 waybar 2>/dev/null || true
fi

# 2. Rofi colors
if [ -f "$ROFI_THEME" ]; then
    sed -i -E "s|^    bg:.*|    bg:        ${BG}e6;|" "$ROFI_THEME"
    sed -i -E "s|^    surface:.*|    surface:   ${SURFACE}ff;|" "$ROFI_THEME"
    sed -i -E "s|^    text:.*|    text:      ${FG}ff;|" "$ROFI_THEME"
    sed -i -E "s|^    subtext:.*|    subtext:   ${SUBTEXT}ff;|" "$ROFI_THEME"
    sed -i -E "s|^    mauve:.*|    mauve:     ${ACCENT}ff;|" "$ROFI_THEME"
    sed -i -E "s|^    border:.*|    border:    ${ACCENT}ff;|" "$ROFI_THEME"
    sed -i -E "s|^    selected:.*|    selected:  ${SELECTED}ff;|" "$ROFI_THEME"
    sed -i -E "s|^    text-color: #.*;|    text-color: ${SEL_FG}ff;|" "$ROFI_THEME"
fi

# 3. Kitty colors
if [ -f "$KITTY_COLORS" ]; then
    sed -i -E "s|^foreground .*|foreground              ${FG}|" "$KITTY_COLORS"
    sed -i -E "s|^background .*|background              ${SURFACE}|" "$KITTY_COLORS"
    sed -i -E "s|^active_tab_background .*|active_tab_background   ${ACCENT}|" "$KITTY_COLORS"
    sed -i -E "s|^active_tab_foreground .*|active_tab_foreground   ${BG}|" "$KITTY_COLORS"
    sed -i -E "s|^inactive_tab_foreground .*|inactive_tab_foreground ${FG}|" "$KITTY_COLORS"
    sed -i -E "s|^inactive_tab_background .*|inactive_tab_background ${BG}|" "$KITTY_COLORS"
    sed -i -E "s|^tab_bar_background .*|tab_bar_background      ${BG}|" "$KITTY_COLORS"
    pkill -SIGUSR1 kitty 2>/dev/null || true
fi

# 4. Dunst colors
if [ -f "$DUNST_RC" ]; then
    sed -i -E "/^\[urgency_low\]/,/^\[/{s|background = .*|background = \"${BG}cc\"|; s|foreground = .*|foreground = \"${FG}\"|; s|frame_color = .*|frame_color = \"${INACTIVE}\"|}" "$DUNST_RC"
    sed -i -E "/^\[urgency_normal\]/,/^\[/{s|background = .*|background = \"${BG}cc\"|; s|foreground = .*|foreground = \"${FG}\"|; s|frame_color = .*|frame_color = \"${ACCENT}\"|}" "$DUNST_RC"
    sed -i -E "/^\[urgency_critical\]/,/^$/{s|background = .*|background = \"${SURFACE}cc\"|; s|foreground = .*|foreground = \"${CRIT}\"|; s|frame_color = .*|frame_color = \"${CRIT}\"|}" "$DUNST_RC"
    if pgrep -x dunst >/dev/null 2>&1; then
        pkill -x dunst && dunst &
    fi
fi

# 5. Wlogout colors
if [ -f "$WLOGOUT_CSS" ]; then
    sed -i -E "/^button \{/,/^\}/{s|color: #.*;|color: ${FG};|; s|background-color: #.*;|background-color: ${SURFACE};|; s|border: 2px solid #.*;|border: 2px solid ${INACTIVE};|}" "$WLOGOUT_CSS"
    sed -i -E "/^button:hover \{/,/^\}/{s|background-color: #.*;|background-color: ${ACCENT};|; s|color: #.*;|color: ${SEL_FG};|; s|border-color: #.*;|border-color: ${ACCENT};|}" "$WLOGOUT_CSS"
fi

# 6. Hyprland borders (live + persist in hyprland.lua)
if [ -f "$HYPR_LUA" ]; then
    sed -i -E "s|active_border = \"rgba\([^\"]+\)\"|active_border = \"rgba(${BORDER_RGBA})\"|" "$HYPR_LUA"
    sed -i -E "s|inactive_border = \"rgba\([^\"]+\)\"|inactive_border = \"rgba(${INACTIVE_RGBA})\"|" "$HYPR_LUA"
fi

if command -v hyprctl >/dev/null 2>&1; then
    hyprctl keyword general:col.active_border "rgba(${BORDER_RGBA})" >/dev/null 2>&1 || true
    hyprctl keyword general:col.inactive_border "rgba(${INACTIVE_RGBA})" >/dev/null 2>&1 || true
fi

notify-send "Theme Switcher" "Applied theme: $choice" -i preferences-desktop-theme 2>/dev/null || true

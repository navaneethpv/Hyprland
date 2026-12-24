#!/usr/bin/env bash

TYPE="$1"

case "$TYPE" in
    cpu)
        PCT=$(awk '/^cpu / {usage=($2+$4)*100/($2+$4+$5); printf "%.0f\n", usage}' /proc/stat)
        COLOR="#89b4fa"
        BACK_COLOR="#5882d6"
        ;;
    ram)
        PCT=$(free | awk '/Mem:/ {printf "%.0f\n", $3/$2 * 100}')
        COLOR="#a6e3a1"
        BACK_COLOR="#6cb567"
        ;;
    disk)
        PCT=$(df --output=pcent / 2>/dev/null | tail -n 1 | tr -dc '0-9')
        COLOR="#f9e2af"
        BACK_COLOR="#d4b572"
        ;;
    *)
        exit 1
        ;;
esac

[ -z "$PCT" ] && PCT=0
(( PCT < 0 )) && PCT=0
(( PCT > 100 )) && PCT=100

OUT="/tmp/eww_${TYPE}_${PCT}.svg"

if [ ! -f "$OUT" ]; then
    rm -f /tmp/eww_${TYPE}_*.svg
    Y=$(( 92 - (PCT * 84 / 100) ))
    Y_BACK=$(( Y - 3 ))

    cat > "$OUT" << EOF
<svg xmlns="http://www.w3.org/2000/svg" width="92" height="92" viewBox="0 0 92 92">
  <defs>
    <clipPath id="clip">
      <circle cx="46" cy="46" r="43"/>
    </clipPath>
  </defs>
  <circle cx="46" cy="46" r="43" fill="#181825"/>
  <g clip-path="url(#clip)">
    <path d="M -4 ${Y_BACK} Q 23 $((Y_BACK+7)), 46 ${Y_BACK} T 96 ${Y_BACK} L 96 96 L -4 96 Z" fill="${BACK_COLOR}" fill-opacity="0.45"/>
    <path d="M -4 ${Y} Q 20 $((Y-7)), 46 ${Y} T 96 ${Y} L 96 96 L -4 96 Z" fill="${COLOR}" fill-opacity="0.72"/>
  </g>
  <circle cx="46" cy="46" r="43" fill="none" stroke="${COLOR}" stroke-width="2.5" stroke-opacity="0.75"/>
</svg>
EOF
fi

echo "$OUT"

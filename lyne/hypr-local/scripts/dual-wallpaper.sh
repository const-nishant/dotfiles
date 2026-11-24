#!/bin/bash
# Per-display wallpapers (state.json wallpaper.outputs / wallpaper.base), put
# back at login after lyne's wallpaper-boot.sh has shown one image everywhere.
state="$HOME/.config/quickshell/state.json"
[[ -f "$state" ]] || exit 0
for _ in $(seq 1 40); do [[ "$(awww query 2>/dev/null | wc -l)" -ge 2 ]] && break; sleep 0.5; done
sleep 2
base="$(jq -r '.wallpaper.base // empty' "$state")"
while read -r out; do
    img="$(jq -r --arg o "$out" '.wallpaper.outputs[$o] // empty' "$state")"
    [[ -z "$img" ]] && img="$base"
    [[ -f "$img" ]] && awww img -o "$out" "$img" --transition-type none
done < <(awww query | sed -n 's/^: \([^:]*\):.*/\1/p')

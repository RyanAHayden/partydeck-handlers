#!/bin/bash
# build.sh: package the handlers from this machine's PartyDeck (~/.local/share/partydeck/handlers) into dist/*.pd2,
# the zip PartyDeck's Import button takes. Game paths are cleared (as PartyDeck's own Export does) and logs, demos and
# Plutonium UI state are left out.
set -euo pipefail
cd "$(dirname "$0")"; src=${PD:-~/.local/share/partydeck}/handlers
rm -rf dist; mkdir -p dist
for h in "CoD BO1 Zombies" "CoD BO2 Zombies" "CoD BO2 MP" "CoD WaW Zombies"; do
	t=$(mktemp -d); cp -a "$src/$h/." "$t/"
	find "$t" \( -name 'console*.log' -o -name 'games_*.log' -o -path '*/demos/*' -o -name imgui.ini \) -delete
	find "$t" -type d -empty -delete
	jq '.path_gameroot = ""' "$src/$h/handler.json" > "$t/handler.json"
	f="dist/${h// /-}.pd2"; (cd "$t" && zip -q -r -X "$OLDPWD/$f" .); rm -rf "$t"
	echo "$f $(du -h "$f" | cut -f1)"
done

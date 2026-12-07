#!/bin/bash
# build.sh: package the handlers from this machine's PartyDeck (~/.local/share/partydeck/handlers) into dist/*.pd2,
# the zip PartyDeck's Import button takes. Game paths are cleared (as PartyDeck's own Export does) and logs, demos and
# Plutonium UI state are left out.
# BO3 (EZZ boiii): without EZZ's boiii.exe and the game's BlackOps3.exe (people get boiii.exe from EZZ). The EZZ data
# (its scripts with the PartyDeck changes) and graphics settings come from a profile (PROFILE=, default the first),
# without its EZZ keys; boiii.exe unpacks ext.dll itself.
set -euo pipefail
cd "$(dirname "$0")"; pd=${PD:-~/.local/share/partydeck}; src=$pd/handlers
rm -rf dist; mkdir -p dist
pkg() {  # pkg DIR NAME: zip DIR (then removed) as dist/NAME.pd2
	local f="dist/${2// /-}.pd2"
	(cd "$1" && zip -q -r -X "$OLDPWD/$f" .); rm -rf "$1"
	echo "$f $(du -h "$f" | cut -f1)"
}
for h in "CoD BO1 Zombies" "CoD BO2 Zombies" "CoD BO2 MP" "CoD WaW Zombies"; do
	t=$(mktemp -d); cp -a "$src/$h/." "$t/"
	find "$t" \( -name 'console*.log' -o -name 'games_*.log' -o -path '*/demos/*' -o -name imgui.ini \) -delete
	find "$t" -type d -empty -delete
	jq '.path_gameroot = ""' "$src/$h/handler.json" > "$t/handler.json"
	pkg "$t" "$h"
done
h="CoD BO3 Zombies"; pr="$pd/profiles/${PROFILE:-$(ls "$pd/profiles" | head -1)}"
t=$(mktemp -d); cp -a "$src/$h/." "$t/"
rm -f "$t"/overlay/*.exe; rm -rf "$t/profile_copy_windata"
mkdir -p "$t/profile_copy_windata/AppData/Local/boiii" "$t/profile_copy_gamesave/boiii_players/user"
cp -a "$pr/windata/AppData/Local/boiii/data" "$t/profile_copy_windata/AppData/Local/boiii/"
cp "$pr/gamesaves/$h/boiii_players/config.ini" "$t/profile_copy_gamesave/boiii_players/"
echo 'set com_maxfps "120"' > "$t/profile_copy_gamesave/boiii_players/user/config.cfg"
jq '.path_gameroot = "" | .info = "Needs EZZ boiii.exe in the game folder (see the README). The host starts a Zombies private game; the others join by themselves."' \
	"$src/$h/handler.json" > "$t/handler.json"
pkg "$t" "$h"

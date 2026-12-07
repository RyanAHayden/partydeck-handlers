# PartyDeck handlers: Call of Duty via Plutonium

[PartyDeck](https://github.com/partydeck/partydeck) handlers for split-screen Plutonium Call of Duty on one PC or
Steam Deck. Download the `.pd2` files from the [latest release](../../releases/latest) and add them with PartyDeck's
**Import** button, then point each one at your Steam install of the game.

| Handler | Game | Joining |
|---|---|---|
| CoD BO1 Zombies | Black Ops (t5sp) | Host: Zombies > Online > Private Match > Start Match |
| CoD BO2 Zombies | Black Ops II (t6zm) | Host: Online > create the lobby and start |
| CoD BO2 MP | Black Ops II (t6mp) | Host: Online > create the lobby and start |
| CoD WaW Zombies | World at War (t4sp) | Host: start a private Co-op game |

The other instances join automatically: these games can't join another local instance from their menus, so each
handler runs a small script beside the game (`partydeck-autojoin.sh`, started by `Plutonium/partydeck.bat`) that
connects it to whichever instance starts a match. In Zombies:

- the match waits until every instance is in (MIN PLAYERS = instance count); in BO2, players who join during round 1
  spawn instead of spectating;
- BO1 and BO2: at game over, the host's screen offers RESTART (A, same map) or MENU (X).

The handlers also hide Plutonium's watermark and run each instance with vsync off and a 120 fps cap. On a 60 Hz
screen such as the Steam Deck's, change `com_maxfps 120` in the handler's arguments to 60.

The separate `partydeck-autojoin` script from the first release is no longer needed: stop it if you still run it.

## Notes

- Plutonium runs offline in LAN mode (`-lan`), so no Plutonium account is needed. The handlers include Plutonium's
  client files.
- Proton: GE-Proton with PartyDeck's "Proton WOW64" option on. NTSYNC helps BO1.
- BO2: controller vibration can disconnect controllers; turn it off in the game's Gamepad settings.
- BO1: the handler includes Proton's 32-bit DXVK `d3d9.dll`, which replaces the old SweetFX `d3d9.dll` some BO1
  installs ship. That SweetFX file crashes in a window and shows black under gamescope.

## Credits

Based on wunner's BO2 handlers and fra98_'s BO1 handler from the PartyDeck community, and on
[Plutonium](https://plutonium.pw). `build.sh` packages the handlers from a PartyDeck install.

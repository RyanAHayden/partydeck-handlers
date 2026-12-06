# PartyDeck handlers: Call of Duty via Plutonium

[PartyDeck](https://github.com/partydeck/partydeck) handlers for split-screen Plutonium Call of Duty on one PC or
Steam Deck. Download the `.pd2` files from the [latest release](../../releases/latest) and add them with PartyDeck's
**Import** button, then point each one at your Steam install of the game.

| Handler | Game | Joining |
|---|---|---|
| CoD BO1 Zombies | Black Ops (t5sp) | Host: Zombies > Online > Private Match > Start Match. The others join automatically\* |
| CoD BO2 Zombies | Black Ops II (t6zm) | Host: Online > create the lobby and start. The others join automatically\* |
| CoD BO2 MP | Black Ops II (t6mp) | Host: Online > create the lobby and start. The others join automatically\* |
| CoD WaW Zombies | World at War (t4sp) | Host a private Co-op game; the others open the console and type `connect :28960` |

\* BO1 and BO2 can't join another local instance from their menus, so **run [`partydeck-autojoin`](partydeck-autojoin)
alongside PartyDeck** (start it before or after, it exits with PartyDeck). When one instance starts a match it connects
the others to it. In Zombies the match also waits until every instance is in (MIN PLAYERS = instance count), and in BO2
Zombies players who join during round 1 spawn instead of spectating.

```sh
curl -fsSLo ~/.local/bin/partydeck-autojoin https://raw.githubusercontent.com/RyanAHayden/partydeck-handlers/main/partydeck-autojoin
chmod +x ~/.local/bin/partydeck-autojoin
partydeck-autojoin &   # then start PartyDeck
```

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

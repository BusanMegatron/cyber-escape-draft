# 10 — main.gd: level setup and access check

## Open this file

- [`scripts/main.gd`](../../scripts/main.gd#L1-L68)

`main.gd` is the level coordinator. The same script is used in Level 1 and Level 2; differences come from exported variables `level` and `room_width`.

## Variables

At the top of the file ([lines 3–13](../../scripts/main.gd#L3-L13)):

- `WALL_SCENE` is the wall scene used for instancing;
- `level` and `room_width` are set in the Inspector of each level scene;
- `player`, `door`, and `terminal` are found in the scene tree;
- `cards_needed` is counted from child cards under `Room/Cards`;
- `finished` prevents repeated exit or defeat handling.

The terminal is found with `get_node_or_null()` because Level 1 has no terminal. That lets one script work for both levels.

## _ready()

In [`_ready()`](../../scripts/main.gd#L16-L30), the order is:

1. Clear the inventory.
2. Generate the room and obstacles.
3. Set the camera right limit.
4. Set up the HUD.
5. Connect health, defeat, inventory, door, and terminal signals.
6. Check access and the hint immediately.

## Access check

[`_check_access()`](../../scripts/main.gd#L46-L50) is the central level rule:

- enough cards are collected;
- and either there is no terminal, or the terminal is active.

If both conditions are true, `door.unlock()` is called.

[`_update_hint()`](../../scripts/main.gd#L53-L68) chooses the Slovak hint based on state: door open, door opening, player near terminal, cards missing, or terminal still needed.

## Screenshots to take

1. Start of `main.gd` through the end of `_ready()`.
2. `_check_access()` and `_update_hint()`.
3. Inspector of Level 1 and Level 2 roots: `level`, `room_width`.

## Say it in Slovak

„Hlavný skript úrovne kontroluje karty a terminál. Keď sú podmienky splnené, odomkne bránu.“

## Self-check

- Why is `cards_needed` not typed as a fixed number?
- Why use `get_node_or_null()` for the terminal?
- Which signals call `_check_access()`?

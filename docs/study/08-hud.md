# 08 — HUD

## Open these files

- [`ui/hud.tscn`](../../ui/hud.tscn)
- [`scripts/hud.gd`](../../scripts/hud.gd)

## What the HUD shows

The HUD is a `CanvasLayer`, so it is drawn above the game and does not move with the camera. It shows:

- sector name;
- hint text;
- card counter `KARTY 0 / 1`;
- three health marks;
- key reminders.

## Code

[`setup(level, total, health)`](../../scripts/hud.gd#L6-L11) is called by the level script at startup. It stores how many cards are needed, sets the sector name, connects to `Inventory.inventory_changed`, and draws the starting values.

[`update_hud()`](../../scripts/hud.gd#L14-L16) counts cards in the inventory and updates the counter text.

[`show_health()`](../../scripts/hud.gd#L19-L21) loops through the three health elements and colors active ones pink and lost ones dark.

[`set_hint()`](../../scripts/hud.gd#L24-L25) only changes the hint text. `main.gd` decides which hint is needed.

## Important separation

The HUD only displays state. It does not store cards, does not own health, and does not decide whether the door is open.

## Screenshots to take

1. HUD in Level 1.
2. Scene Tree of `hud.tscn`.
3. `setup()` and `update_hud()`.

## Say it in Slovak

„HUD zobrazuje počet kariet, zdravie a nápovedu. Aktualizuje sa cez signál z inventára.“

## Self-check

- Why is the HUD a `CanvasLayer`?
- How does the HUD know how many cards the level needs?
- Who decides the hint text?

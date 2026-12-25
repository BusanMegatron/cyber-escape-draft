# 06 — Inventory Autoload

## Open these files

- [`scripts/inventory.gd`](../../scripts/inventory.gd)
- [`project.godot`, Autoload](../../project.godot#L18-L20)

## Main idea

`Inventory` is a global object that lives for the whole game run and does not disappear when scenes change. Collected cards can be stored in one place, while HUD and the level script react to changes.

## What is inside

- Signal `inventory_changed` ([line 3](../../scripts/inventory.gd#L3)).
- Array `items: Array[String]` ([line 6](../../scripts/inventory.gd#L6)). Every card is a separate `"access_card"` entry, even when names match. That is why the card count uses `items.count("access_card")`.
- [`add_item()`](../../scripts/inventory.gd#L9-L11) adds an item and emits the signal.
- [`has_item()`](../../scripts/inventory.gd#L14-L15) checks whether an item exists.
- [`clear_inventory()`](../../scripts/inventory.gd#L18-L23) clears the array at level start and emits the signal if the array was not empty.

## Who listens to the signal

- `hud.gd` updates the card counter.
- `main.gd` checks whether the door can open.

The inventory itself draws nothing and opens no door. It only stores data and announces: “something changed.”

## Screenshots to take

1. The whole `inventory.gd` file — it is small.
2. Autoload settings in Project Settings.
3. A hand-drawn chain: card → Inventory → signal → HUD and door.

## Say it in Slovak

„Inventár je Autoload. Keď hráč získa kartu, inventár ju uloží a vyšle signál inventory_changed.“

## Self-check

- Why are two identical cards stored as two entries?
- Who reacts to `inventory_changed`?
- Why is the inventory cleared at the start of each level?

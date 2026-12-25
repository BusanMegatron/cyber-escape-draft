# 07 — Access card

## Open these files

- [`scenes/access_card.tscn`](../../scenes/access_card.tscn)
- [`scripts/access_card.gd`](../../scripts/access_card.gd)

## Scene

The root is an `Area2D` with a `Sprite2D` and a 30 × 20 `CollisionShape2D`. The card is on layer 4 (`Interactables`) and watches layer 2 (`Player`).

An `Area2D` does not block movement. It only notices when the player body enters its area.

## Code

In [`_ready()`](../../scripts/access_card.gd#L6-L10):

- `body_entered` is connected to `_on_body_entered()`;
- a looping Tween moves the sprite up 4 pixels and back down, making the card hover.

In [`_on_body_entered()`](../../scripts/access_card.gd#L13-L18):

1. It checks that the entering body really is the player.
2. It checks that the card is not already queued for deletion. This prevents double collection.
3. `"access_card"` is added to the inventory.
4. `queue_free()` removes the card from the scene.

## Event chain

Player touches card → `body_entered` → `Inventory.add_item()` → `inventory_changed` → HUD updates the counter and `main.gd` checks the door.

## Screenshots to take

1. Card Scene Tree.
2. Inspector: Collision Layer 4, Mask 2.
3. The whole `access_card.gd` file.
4. Before and after collecting the card, with the HUD counter visible.

## Say it in Slovak

„Karta je Area2D. Keď do nej vstúpi hráč, pridá sa do inventára a karta zo scény zmizne.“

## Self-check

- Why is the card an `Area2D` and not a `StaticBody2D`?
- Why check `is_queued_for_deletion()`?
- What does the Tween do in this scene?

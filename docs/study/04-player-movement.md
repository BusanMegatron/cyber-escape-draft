# 04 — Player and movement

## Open these files

- [`scenes/player.tscn`](../../scenes/player.tscn)
- [`scripts/player.gd`](../../scripts/player.gd)

## Player scene

The root is a `CharacterBody2D`. Inside it:

- `Sprite2D` — character image;
- `CollisionShape2D` — 32 × 32 rectangle;
- `Invulnerability` — Timer, explained in the next note.

The player is on collision layer 2 (`Player`) and collides with layer 1 (`World`). `motion_mode = 1` means top-down movement without gravity.

## Movement code

The key function is [`_physics_process()`](../../scripts/player.gd#L15-L24):

1. `Input.get_vector()` builds a direction from the four WASD actions.
2. The direction is multiplied by `speed = 200`.
3. The result is stored in `velocity`.
4. `move_and_slide()` moves the body and handles wall collisions.
5. If the player moves left or right, the sprite flips with `flip_h`.

`get_vector()` also normalizes diagonal movement, so moving diagonally is not faster than moving straight.

## Screenshots to take

1. Scene Tree of `player.tscn`.
2. Player Inspector: Collision Layer and Mask.
3. The whole `_physics_process()` function.

## Say it in Slovak

„Hráč je CharacterBody2D. Smer získavam cez Input.get_vector a pohyb vykonáva move_and_slide, takže hráč sa zastaví o steny.“

## Self-check

- Why is the player a `CharacterBody2D` and not an `Area2D`?
- What does `move_and_slide()` do?
- Why is diagonal movement not faster?

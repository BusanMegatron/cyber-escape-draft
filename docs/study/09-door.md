# 09 — Door and opening animation

## Open these files

- [`scenes/door.tscn`](../../scenes/door.tscn)
- [`scripts/door.gd`](../../scripts/door.gd)

## Door scene

The root is a `StaticBody2D` on layer 1 (`World`). Inside it:

- `OpenExit` — open-gate image, hidden at first;
- `Sprite2D` — closed door leaf;
- `CollisionShape2D` 80 × 40 — physical blocker;
- `ExitArea` — `Area2D` on layer 4 that notices the player in the exit;
- `AnimationPlayer` — 0.6-second `open` animation that squashes the leaf vertically.

The door has two jobs: block the player before opening and detect the exit after opening. That is why it needs both a `StaticBody2D` and a separate `Area2D`.

## Code

Custom door signals are `unlocked` and `exit_reached` ([lines 3–4](../../scripts/door.gd#L3-L4)).

In [`_ready()`](../../scripts/door.gd#L9-L12), these signals are connected:

- `AnimationPlayer.animation_started`;
- `AnimationPlayer.animation_finished`;
- `ExitArea.body_entered`.

[`unlock()`](../../scripts/door.gd#L15-L17) starts the animation if the door is not open yet and the animation is not already playing.

When the animation starts, the green exit is shown. When it finishes ([lines 24–30](../../scripts/door.gd#L24-L30)), the leaf is hidden, collision is disabled with `set_deferred()`, `is_open` becomes `true`, and `unlocked` is emitted.

`set_deferred()` is used because changing a physics shape directly inside a physics callback is unsafe; the change is postponed to a safe moment.

If the player enters `ExitArea` while the door is open, `exit_reached` is emitted.

## Screenshots to take

1. Door Scene Tree.
2. AnimationPlayer with the `open` animation.
3. The whole `_on_open_finished()` function.
4. Closed and open door in the running game.

## Say it in Slovak

„Brána sa otvorí animáciou. Kolízia sa vypne až po signáli animation_finished a potom môže hráč prejsť cez ExitArea.“

## Self-check

- Why is collision disabled only after the animation?
- Why does the door need a separate `ExitArea`?
- What happens if the player enters ExitArea before opening?

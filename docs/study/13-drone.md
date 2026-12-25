# 13 — Drones

## Open these files

- [`scenes/drone.tscn`](../../scenes/drone.tscn)
- [`scripts/drone.gd`](../../scripts/drone.gd)

## Scene

The root is an `Area2D` named `EnemyHitbox`, layer 3 (`Enemies`), mask 2 (`Player`). Inside are a sprite, a 36 × 26 shape, and `VisibleOnScreenNotifier2D`.

A drone is not a physical body: it does not push the player. It notices contact and deals damage.

## Patrol settings

At the top of [`drone.gd`](../../scripts/drone.gd#L3-L6):

- `@export patrol_offset` — where the drone flies from its start;
- `@export speed` — movement speed;
- `start` and `target` are remembered at startup.

`@export` means each drone can be tuned separately in the Inspector without changing code.

## Wake-up

In [`_ready()`](../../scripts/drone.gd#L9-L12), physics processing starts disabled. `VisibleOnScreenNotifier2D.screen_entered` is connected one-shot (`CONNECT_ONE_SHOT`) to `_wake_up()`. When the drone first enters the camera view, patrol starts.

This is one of the planned extra signals.

## Patrol and damage

In [`_physics_process()`](../../scripts/drone.gd#L15-L18), the drone moves toward its target with `move_toward()`. When it reaches the target, it switches the target back to the start and flies back.

On player contact ([lines 21–23](../../scripts/drone.gd#L21-L23)), it calls `body.take_damage()`. The `has_method()` check protects against objects without that method.

## Screenshots to take

1. Drone Scene Tree.
2. Inspector of one Level 2 drone: Patrol Offset and Speed.
3. `_ready()` and `_physics_process()`.
4. Output message `VisibleOnScreenNotifier2D.screen_entered`.

## Say it in Slovak

„Dron patroluje medzi dvoma bodmi. Aktivuje sa signálom screen_entered a pri dotyku hráčovi odoberie život.“

## Self-check

- Why is the drone an `Area2D` and not a `CharacterBody2D`?
- What does `CONNECT_ONE_SHOT` do?
- How do the Level 2 drones differ from each other?

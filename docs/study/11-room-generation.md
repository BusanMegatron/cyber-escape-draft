# 11 — Room, wall, and obstacle generation

## Open these files

- [`scripts/main.gd`, create_wall and generation](../../scripts/main.gd#L91-L130)
- [`scenes/wall.tscn`](../../scenes/wall.tscn)

## Wall as an object

`wall.tscn` is a small 40 × 40 `StaticBody2D` with an image and collision on the `World` layer. The same scene is reused many times.

## create_wall()

In [`create_wall(pos, obstacle)`](../../scripts/main.gd#L91-L96):

1. `WALL_SCENE.instantiate()` creates a new wall instance. This is the required object instancing.
2. The wall position is set.
3. If it is an obstacle, the image changes to a crate.
4. The wall is added under `Room/Walls`.

## generate_room()

[`generate_room()`](../../scripts/main.gd#L99-L113) places walls around the room perimeter in loops, every 40 pixels. Width depends on `room_width`, so Level 2 is wider while using the same code.

Half-size 40 × 20 blocks close the remaining gap at the bottom sides. They get a new `RectangleShape2D` so the shared wall shape is not changed for every wall.

## generate_obstacles()

[`generate_obstacles()`](../../scripts/main.gd#L116-L130) places crates at different coordinates for Level 1 and Level 2. The layouts differ even though the script is shared.

## Important defence detail

Walls are visible in the game, but the `Walls` node is empty in the editor before running: walls appear only when `_ready()` runs. During play, they can be inspected through Scene → Remote.

## Screenshots to take

1. The whole `create_wall()` function.
2. One loop from `generate_room()`.
3. Remote Scene Tree during play with `Room/Walls` expanded.
4. Both level layouts from above.

## Say it in Slovak

„Steny vytváram inštancovaním scény wall.tscn. Obvod miestnosti a prekážky generujú cykly v hlavnom skripte.“

## Self-check

- What does `instantiate()` do?
- Why is a crate the same wall scene with a different image?
- Why are walls not visible in the editor before running?

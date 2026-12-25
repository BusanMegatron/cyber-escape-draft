# 15 — Level 1

## Open these files

- [`scenes/main.tscn`](../../scenes/main.tscn)
- [`scripts/main.gd`](../../scripts/main.gd)

## Scene composition

The root `Main` uses `main.gd` with `level = 1` and `room_width = 960`. Inside it:

- `City` — parallax background;
- `Camera2D`;
- `Room` with an offset position;
- `Floor` — TileMap floor;
- `Walls` — empty node where code adds walls;
- `Cards` with one card;
- one drone;
- door;
- player;
- HUD and Game Over.

Most objects are instances of separate scenes: Player, Door, AccessCard, Drone, HUD, GameOver, City, and Floor. The level assembles them instead of drawing everything from scratch.

## How it is played

1. The player starts on the left.
2. A drone patrols the middle of the room.
3. The card is at the bottom right.
4. After collecting it, the counter becomes 1 / 1.
5. The door at the top center opens.
6. The player enters the gate and moves to Level 2.

There is no terminal here, so the door condition is only the card.

## Screenshots to take

1. Full Level 1 Scene Tree.
2. Level in game before collecting the card.
3. Open door with HUD 1 / 1.
4. Inspector of the `Main` root.

## Say it in Slovak

„Prvá úroveň má jednu kartu a jedného drona. Po získaní karty sa otvorí brána do druhej úrovne.“

## Self-check

- Which level nodes are instances of other scenes?
- Why is `Walls` empty in the editor?
- How is the door condition different from Level 2?

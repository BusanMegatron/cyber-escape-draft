# 16 — Level 2

## Open these files

- [`scenes/level2.tscn`](../../scenes/level2.tscn)
- [`scripts/main.gd`](../../scripts/main.gd)

## Scene composition

The root `Level2` uses the same `main.gd`, but with `level = 2` and `room_width = 1440`. The room is wider than the screen, so the camera follows the player.

Inside the level:

- `City` parallax background;
- `Camera2D` with a wider right limit;
- `Room` with TileMap floor and generated walls;
- two cards: West and East;
- one terminal at the top right;
- three drones with different patrol offsets and speeds;
- door at the top center;
- player, HUD, and Game Over.

## How it is played

The player must collect both cards and activate the terminal. Order is free. If the player leaves during hacking, terminal progress resets. When all conditions are complete, the door opens. Entering it leads to the victory screen.

Health and cards reset between levels because each level scene creates a new player and `main.gd` clears the inventory at startup.

## Why this level is different

Compared with Level 1, this level has a wider room, camera movement, more cards, a terminal task, more drones, and a different obstacle layout. That is what makes the two content scenes genuinely different, not just recolored.

## Screenshots to take

1. Full Level 2 Scene Tree.
2. Left side of the level with the West card.
3. Right side with terminal and East card.
4. Inspector values of all three drones.
5. Open door after both cards and terminal.

## Say it in Slovak

„Druhá úroveň je širšia, kamera sleduje hráča a okrem dvoch kariet treba aktivovať aj terminál.“

## Self-check

- Which exported values make this scene Level 2?
- Why does the camera move here but not really in Level 1?
- What three conditions open the door?

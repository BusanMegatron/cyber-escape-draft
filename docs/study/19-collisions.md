# 19 — Collision layers, masks, and areas

## Open these files

- [`project.godot`, layer names](../../project.godot#L61-L66)
- [`scenes/player.tscn`](../../scenes/player.tscn)
- [`scenes/wall.tscn`](../../scenes/wall.tscn)
- [`scenes/door.tscn`](../../scenes/door.tscn)
- [`scenes/drone.tscn`](../../scenes/drone.tscn)
- [`scenes/access_card.tscn`](../../scenes/access_card.tscn)
- [`scenes/terminal.tscn`](../../scenes/terminal.tscn)

## Layer versus Mask

- **Collision Layer** says what the object is.
- **Collision Mask** says what the object looks for or collides with.

In scene text files, layer buttons appear as values 1, 2, 4, and 8. Those are bit values for layers 1, 2, 3, and 4.

## Project table

| Layer | Objects | Mask |
|---|---|---|
| 1 World | Wall, Door body | 2 Player |
| 2 Player | CharacterBody2D | 1 World |
| 3 Enemies | Drone hitboxes | 2 Player |
| 4 Interactables | AccessCard, ExitArea, TerminalArea | 2 Player |

The player physically collides only with World. Drones and interactables are areas watching for the player, so they detect contact without blocking movement.

## Four collision areas

Level 2 contains four area types:

1. access cards;
2. door ExitArea;
3. drone hitboxes;
4. terminal area.

There are more than four area instances because there are two cards and three drones.

## How to inspect visually

In Godot, enable Debug → Visible Collision Shapes, then run the game. Shapes become visible over sprites, which makes layers and areas easier to explain.

## Screenshots to take

1. Layer Names in Project Settings.
2. Inspector Collision section for player, wall, drone, and card.
3. Game with Visible Collision Shapes enabled.

## Say it in Slovak

„Projekt používa štyri kolízne vrstvy: World, Player, Enemies a Interactables. Hráč fyzicky koliduje so svetom a oblasti ho len detegujú.“

## Self-check

- What is the difference between Layer and Mask?
- Why does the player mask contain only World?
- Which four area types exist in Level 2?

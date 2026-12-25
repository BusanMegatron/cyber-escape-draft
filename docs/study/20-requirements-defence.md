# 20 — Requirements, signals, and defence

## Requirement map

| Requirement | Where it is |
|---|---|
| Intro menu + instructions | `ui/main_menu.tscn`, `ui/instructions.tscn`, `scripts/menu.gd` |
| 2 different content scenes | `scenes/main.tscn`, `scenes/level2.tscn` |
| Extra functionality 1 | Collecting cards with HUD counter |
| Extra functionality 2 | Door unlocking after conditions |
| Extra functionality 3 | Drones, health, Game Over |
| Extra functionality 4 | Terminal hacking |
| 4 collision layers | World, Player, Enemies, Interactables |
| 4 collision areas | Cards, ExitArea, drone hitboxes, TerminalArea |
| At least 3 extra signals | See signal table below |
| Keyboard Input Map | WASD, E, R |
| Parallax2D, min. 3 layers | `scenes/city.tscn`: Far, Mid, Near |
| TileMap | `scenes/floor1.tscn`, `scenes/floor2.tscn` |
| Timer | Player `Invulnerability`, 1.4 seconds |
| Object instance | Walls via `instantiate()`, plus instanced scenes |

## Planned extra signals

| Signal | File | What it does |
|---|---|---|
| `AnimationPlayer.animation_finished` | `scripts/door.gd` | Finishes door opening and disables collision |
| `Tween.finished` | `scripts/terminal.gd` | Completes terminal hacking |
| `ProgressBar.value_changed` | `scripts/terminal.gd` | Updates hack percent label |
| `VisibleOnScreenNotifier2D.screen_entered` | `scripts/drone.gd` | Wakes a drone when it enters camera view |

Custom signals and `body_entered` are also used, but they are not counted in this planned extra-signal list.

Important: it is still not confirmed which of these signals were already covered in practical classes. That must be checked before claiming they are new.

## Defence route

A clear explanation order:

1. Start from the menu and Input Map.
2. Show player movement and Timer.
3. Collect a card and explain Inventory signal chain.
4. Show the door opening after `animation_finished`.
5. In Level 2, show terminal Tween and ProgressBar.
6. Show a drone waking through `screen_entered`.
7. Finish with Parallax2D, TileMap, and collision layers.

## Still to verify or change

- Run the project with a window in Godot 4.7.2.
- Check that `screen_entered` really fires at the expected moment in Level 2.
- Confirm which signals count as not covered in class.
- Clean the garbage tail at the end of `README.md`.
- Decide what will change before the final submission version.

## Screenshots to take

1. Output panel with signal messages during play.
2. Requirement checklist filled in by hand.
3. One screenshot for every row of the requirement map.

## Say it in Slovak

„Projekt obsahuje menu, inštrukcie, dve úrovne, zbieranie kariet, terminál, drony, Parallax2D, TileMap, Timer a štyri kolízne vrstvy.“

## Self-check

- Can you explain the card → Inventory → HUD → door chain without reading code?
- Which signal finishes the door opening?
- Which parts still need verification before submission?

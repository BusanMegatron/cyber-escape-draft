# 12 — Camera, restart, exit, and defeat

## Open these files

- [`scripts/main.gd`](../../scripts/main.gd#L33-L88)
- [`scripts/game_over.gd`](../../scripts/game_over.gd)

## Camera

In [`_process()`](../../scripts/main.gd#L33-L34), the camera X position is set to the player X position every frame. The camera does not move vertically. Camera limits are set in level scenes, and `limit_right` is also adjusted in `_ready()` from room width.

Level 1 fits on screen. Level 2 is wider than the screen, so the camera follows the player horizontally.

## Level keys

In [`_unhandled_input()`](../../scripts/main.gd#L37-L43):

- R restarts the current scene;
- Esc returns to the main menu;
- if the level is already finished (`finished = true`), input is ignored.

## Exit

[`_on_exit()`](../../scripts/main.gd#L71-L79) is called by the door signal `exit_reached`:

- after Level 1, `level2.tscn` loads;
- after Level 2, the victory screen loads.

Scene change uses `call_deferred()` because the signal came from a physics event, `body_entered`, and changing scenes directly inside it is unsafe.

## Defeat

[`_on_defeat()`](../../scripts/main.gd#L82-L88) pauses the game, shows Game Over, and gives focus to Retry. Then `game_over.gd` handles the rest: Retry unpauses and restarts the level; Menu unpauses and returns to the menu.

## Screenshots to take

1. `_process()` and `_unhandled_input()`.
2. `_on_exit()` and `_on_defeat()`.
3. Level 2 with the camera on the left and right sides.

## Say it in Slovak

„Kamera sleduje hráča vodorovne. Po vstupe do otvorenej brány sa načíta ďalšia scéna, po porážke sa zobrazí Game Over.“

## Self-check

- Why does the camera move only on X?
- Why use `call_deferred()` for scene change?
- What does the `finished` variable protect?

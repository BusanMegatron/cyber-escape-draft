# 14 — Terminal

## Open these files

- [`scenes/terminal.tscn`](../../scenes/terminal.tscn)
- [`scripts/terminal.gd`](../../scripts/terminal.gd)

The terminal exists only in Level 2. It is the second required task in that level besides the cards.

## Scene

The root is an `Area2D` on layer 4 (`Interactables`), mask 2 (`Player`), with a 76 × 76 shape. Inside are the terminal sprite and a hidden `ProgressBar` with a percent label.

## States

In [`terminal.gd`](../../scripts/terminal.gd#L3-L8):

- signal `activated` — hacking finished;
- signal `status_changed` — HUD hint must update;
- `player_nearby` — player is close;
- `active` — terminal is already activated;
- `hack` — current hacking Tween.

## Entering and leaving

`body_entered` sets `player_nearby = true`. `body_exited` sets it to `false` and, if hacking was running, kills the Tween with `hack.kill()`, resets progress, and hides the bar. Leaving during hacking loses progress.

## Hacking

In [`_unhandled_input()`](../../scripts/terminal.gd#L31-L41), the conditions are: player nearby, terminal not active yet, `interact` action pressed (E), and hacking not already running.

Then a Tween raises `ProgressBar.value` from 0 to 100 over 1.6 seconds. `ProgressBar.value_changed` updates the percent label. `Tween.finished` completes the hack: the terminal turns green, `active = true`, `activated` is emitted, and `main.gd` checks the door again.

This part contains two planned extra signals: `Tween.finished` and `ProgressBar.value_changed`.

## Screenshots to take

1. Terminal before hacking, during percents, and after activation.
2. The whole `_unhandled_input()` function.
3. `_on_leave()` with hack cancellation.
4. Output message `Tween.finished`.

## Say it in Slovak

„Pri termináli hráč stlačí E. Tween postupne naplní ProgressBar a po signáli finished sa terminál aktivuje.“

## Self-check

- What happens if the player leaves at 90 percent?
- How is `activated` different from `status_changed`?
- Why can hacking not be started a second time?

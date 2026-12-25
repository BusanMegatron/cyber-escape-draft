# 05 — Health, damage, and Timer

## Open these files

- [`scripts/player.gd`](../../scripts/player.gd#L27-L43)
- [`scenes/player.tscn`](../../scenes/player.tscn) — `Invulnerability` node
- [`scripts/game_over.gd`](../../scripts/game_over.gd)
- [`ui/game_over.tscn`](../../ui/game_over.tscn)

## Health

The player starts with `health = 3`. There are two custom signals ([lines 3–4](../../scripts/player.gd#L3-L4)):

- `health_changed(health)` — health changed, HUD must redraw the health marks;
- `defeated` — health reached zero, the level must show Game Over.

## take_damage()

In [`take_damage()`](../../scripts/player.gd#L27-L39):

1. If the invulnerability Timer is still running, repeated damage is ignored.
2. Health decreases by 1.
3. `health_changed` is emitted.
4. If health is now 0, `defeated` is emitted.
5. Otherwise the player returns to the start position, becomes semi-transparent, and the Timer starts.

Collected cards are kept because the inventory is not cleared.

## Timer

`Invulnerability` is One Shot with Wait Time = 1.4 seconds. In [`_ready()`](../../scripts/player.gd#L11-L12), its `timeout` signal is connected to a function that restores normal sprite opacity.

This is the required Timer in the project.

## Game Over

When the level receives `defeated`, it pauses the game and shows `GameOver`. That scene uses `process_mode = Always`, so its buttons and keys still work while paused. Retry restarts the current level; Menu returns to the main menu.

## Screenshots to take

1. Inspector of the `Invulnerability` Timer.
2. The whole `take_damage()` function.
3. Game Over screen in the running game.

## Say it in Slovak

„Hráč má tri životy. Po zásahu sa vráti na štart a Timer mu na 1,4 sekundy dá nezraniteľnosť.“

## Self-check

- Why is temporary invulnerability needed?
- How is `health_changed` different from `defeated`?
- Why does Game Over work while the game is paused?

# 03 — Menu, instructions, and navigation

## Open these files

- [`ui/main_menu.tscn`](../../ui/main_menu.tscn)
- [`ui/instructions.tscn`](../../ui/instructions.tscn)
- [`ui/victory.tscn`](../../ui/victory.tscn)
- [`scripts/menu.gd`](../../scripts/menu.gd)

## How it works

One script, `menu.gd`, is shared by several UI scenes: main menu, instructions, and victory. Each scene has a `Buttons` node with buttons inside it.

In [`_ready()`](../../scripts/menu.gd#L4-L7):

- every button connects `mouse_entered`;
- hovering a button gives it focus with `grab_focus()`;
- the first button gets focus immediately, so keyboard navigation works from the start.

In [`_unhandled_input()`](../../scripts/menu.gd#L10-L21):

- Esc returns to the menu unless the current scene is already the main menu;
- W/S and arrow keys move focus between buttons;
- `posmod()` wraps navigation around: after the last button comes the first one again.

Scene changes are at the end of the file ([lines 24–37](../../scripts/menu.gd#L24-L37)): start game, instructions, menu, and quit. Button `pressed` signals are connected inside the `.tscn` files.

## Screenshots to take

1. Main menu in the running game.
2. Scene Tree of `main_menu.tscn`, especially `Buttons`.
3. Instructions screen `Ako hrať`.
4. End of `menu.gd` with the scene-change functions.

## Say it in Slovak

„Úvodné menu a inštrukcie používajú spoločný skript. Tlačidlá fungujú myšou aj klávesnicou a prepínajú scény cez change_scene_to_file.“

## Self-check

- Why does a button need focus?
- Why can one `menu.gd` serve three scenes?
- Where is the button `pressed` signal connected?

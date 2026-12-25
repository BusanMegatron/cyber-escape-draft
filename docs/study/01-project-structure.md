# 01 — Project structure and project.godot

## Open these files

- [`project.godot`](../../project.godot)
- Folders `scenes/`, `scripts/`, `ui/`, and `assets/`

## Main idea

The project is split by file type:

- `scenes/` — level scenes and object scenes: player, door, drone, terminal, card, walls, city, and floor.
- `scripts/` — GDScript logic for those objects.
- `ui/` — menu, instructions, HUD, Game Over, and victory screens.
- `assets/` — images, font, and TileSet.

## Important project settings

- [`run/main_scene`](../../project.godot#L13-L16) points to `res://ui/main_menu.tscn`, so the game starts in the menu, not directly in a level.
- [`Inventory` Autoload](../../project.godot#L18-L20) loads `scripts/inventory.gd` as a global object. Any script can use it by the name `Inventory`.
- Window size is 1088 × 720 and stretch mode is `canvas_items` ([lines 22–26](../../project.godot#L22-L26)).
- The project version marker is Godot 4.7 with the GL Compatibility renderer.

## Screenshots to take

1. FileSystem with `scenes`, `scripts`, and `ui` expanded.
2. Project Settings → Application → Run → Main Scene.
3. Project Settings → Autoload → `Inventory`.

## Say it in Slovak

„Hra sa spúšťa zo scény hlavného menu. Inventár je nastavený ako Autoload, preto je dostupný vo všetkých skriptoch.“

## Self-check

- Why does the game start in the menu instead of `scenes/main.tscn`?
- What does Autoload give you compared with a normal Node in one scene?
- Where are scenes stored, and where are scripts stored?

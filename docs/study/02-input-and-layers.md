# 02 — Input Map and collision layer names

## Open these files

- [`project.godot`, input section](../../project.godot#L28-L59)
- [`project.godot`, layer names](../../project.godot#L61-L66)
- Project Settings → Input Map
- Project Settings → Layer Names → 2D Physics

## Input Map

The project defines its own actions:

| Action | Key | Used for |
|---|---|---|
| `move_up` | W | movement and menu |
| `move_down` | S | movement and menu |
| `move_left` | A | movement |
| `move_right` | D | movement |
| `interact` | E | terminal |
| `restart` | R | restart level |

The point of Input Map is that code checks an action name, not a physical key. For example: `event.is_action_pressed("interact")`. If the key changes in settings, the code does not need to change.

The project also uses built-in Godot actions: `ui_cancel`, `ui_up`, and `ui_down`.

## Layer names

Four 2D physics layers are named:

1. `World`
2. `Player`
3. `Enemies`
4. `Interactables`

These are only names here. Note 19 explains which objects use which layer and mask.

## Screenshots to take

1. Input Map with all six custom actions.
2. Layer Names → 2D Physics with the four names.

## Say it in Slovak

„Klávesy sú mapované cez Input Map. V kóde používam názvy akcií, napríklad interact alebo restart, nie priamo fyzické klávesy.“

## Self-check

- Why is the `interact` action better than checking the E key directly in code?
- Which actions are built in, and which were created for this project?
- What are the four collision layer names?

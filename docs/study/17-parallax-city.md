# 17 — Parallax2D city

## Open this file

- [`scenes/city.tscn`](../../scenes/city.tscn)

## Scene composition

`City` is a reusable background scene. It is instanced in the menu, instructions, victory screen, and both levels.

Inside it:

- `Background` CanvasLayer with the sky sprite;
- `Far` Parallax2D;
- `Mid` Parallax2D;
- `Near` Parallax2D.

Each Parallax2D layer contains a skyline sprite.

## Settings

| Layer | Scroll Scale | Autoscroll X |
|---|---:|---:|
| Far | 0.15 | -5 |
| Mid | 0.42 | -13 |
| Near | 0.8 | -27 |

Scroll Scale controls how strongly the layer reacts to camera movement. Smaller values feel farther away. Autoscroll moves the layer slowly even without camera movement, so the city feels alive in the menu too.

The assignment asks for Parallax2D with at least 3 layers. This scene has exactly three Parallax2D layers, plus the static sky behind them.

## Screenshots to take

1. Scene Tree of `city.tscn`.
2. Inspector of Far, Mid, and Near showing Scroll Scale and Autoscroll.
3. Menu background and Level 2 background for comparison.

## Say it in Slovak

„Pozadie mesta má tri Parallax2D vrstvy. Každá má iný scroll scale a autoscroll, preto vzniká pocit hĺbky.“

## Self-check

- Which layer should move slowest, and why?
- What is the difference between Scroll Scale and Autoscroll?
- Where is `city.tscn` reused?

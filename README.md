# MiniHeist

A small top-down 2D stealth game made in Godot 4, built as a learning project
(Milestone 1, "Arcade warm-up", of a Godot learning path).

A thief moves with WASD, collects 5 loot items, avoids guards walking fixed patrol
paths, and reaches the exit before the timer runs out. Touching a guard loses the
round, and you can restart.

## Status

Work in progress, built one lesson at a time. The lessons are in
[docs/lessons](docs/lessons/README.md), so you can follow along and build it yourself.

- [x] 1.1 Editor and first scene
- [x] 1.2 Player movement (`CharacterBody2D`, Input Map, `move_and_slide`)
- [x] 1.3 Reusable Loot scene (`Area2D`, `body_entered`, groups)
- [ ] 1.4 Guards on `Path2D`/`PathFollow2D`, collision layers and masks
- [ ] 1.5 HUD, `Timer`, win/lose screen, restart
- [ ] 1.6 Tuning and juice with Tweens

## Controls

| Action  | Key     |
| ------- | ------- |
| Move    | W A S D |
| Sprint  | Space   |

## Requirements

- [Godot](https://godotengine.org/download) **4.7.x**, standard build (not .NET)
- The project uses the **Compatibility** renderer, so it can later be exported to the web.

## Running

Open the project in the Godot editor and press **F5**, or run it from a shell:

```sh
# Run the game
godot --path .

# Open the editor
godot --path . -e

# Check that the project and scripts load (parse errors appear in the output)
godot --headless --path . --editor --quit
```

Replace `godot` with the path to your Godot executable. On Windows, use
`Godot_console.exe` so the output appears in the terminal.

## Project layout

```
assets/        sprites, tileset, font and music
docs/lessons/  step-by-step lessons
scenes/        .tscn scenes (main.tscn is the main scene)
scripts/       typed GDScript files
```

## Conventions

- Typed GDScript everywhere: variables, parameters and return values.
- Tunable values are exposed with `@export` so they can be changed in the Inspector.
- Anything reused or testable on its own gets its own `.tscn` scene.
- UTF-8 with LF line endings. `.godot/` is generated cache and is not committed.

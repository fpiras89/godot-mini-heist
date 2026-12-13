# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

**MiniHeist** is a learning project: Milestone 1 ("Arcade warm-up") of a Godot learning path. The path is kept in a Claude Docs doc, "Game dev progress notes", on the **Learning path** tab:
https://claude.ai/artifact/Um6KoaGWMDfKRP9raMCSJw#1b26717b-0c17

**Current lesson: 1.3** (update this line as the user moves to the next lesson).

Read it with the Claude Docs connector (`read`, ref `{"object":"project","id":"e0cec037-9468-4d7a-aeab-c47ed0f7df6c"}`), not a web fetch. It holds the lesson plan, the step-by-step text for each lesson, and the expected scene trees and scripts. Check which lesson the user is on before adding features: lessons introduce concepts in order, and the code should not run ahead of them (for example, no autoloads/globals before lesson 4.4, no node-based state machines before an enum + `match` version).

`docs/lessons/` is a public copy of the Milestone 1 lessons for readers of the GitHub repo: one Markdown file per lesson, plus `companion-videos.md` and `roadmap.md`. The doc stays the source and keeps the user's personal progress (ticked checklists, session log). The repo copy has unticked checklists, no personal notes, and Mermaid diagrams in place of the doc's embedded widgets. When a lesson changes in the doc, update the matching file in `docs/lessons/`.

Reference project: https://github.com/Brackeys/first-game-in-godot, the finished game from the Brackeys beginner video (Godot 4.2, Forward+, untyped GDScript, public domain). It is a platformer built from the same pieces (an Area2D coin, a killzone, a player, a game manager), so it is a useful working example. Translate what you take from it to this project's conventions: typed GDScript, the Compatibility renderer, top-down movement with no gravity, and "signal up" rather than the coin calling the game manager.

Game: a top-down 2D thief moves with WASD, collects 5 loot items, avoids guards on fixed patrol paths, and reaches the exit before a timer runs out. Lose by touching a guard, then restart.

Planned lessons for this project:
1.1 editor and first scene (`Main` Node2D with a `Thief` Sprite2D and `thief.gd`) · 1.2 CharacterBody2D movement with Input Map and `move_and_slide` · 1.3 reusable Loot scene (Area2D, `body_entered`, groups) · 1.4 guards on Path2D/PathFollow2D, collision layers and masks · 1.5 HUD on a CanvasLayer, Timer, win/lose screen, `reload_current_scene` · 1.6 tuning and juice with Tweens.

Milestones 2–6 (click-to-move, squads, guard AI, a full mission, shipping to itch.io) are a separate game, so they are out of scope here unless the user says otherwise.

## Conventions

- Godot **4.7.x**, standard build (not .NET). Plan to move to 4.8 once it is stable. Use only Godot 4 APIs (`CharacterBody2D`, `TileMapLayer`, `@export`, `@onready`, signals with `.connect(callable)`).
- **Typed GDScript** throughout: type every variable, parameter and return value (`func _process(delta: float) -> void`).
- Expose tunable values with `@export` so they can be changed in the Inspector.
- Make anything that appears more than once, or that should be testable on its own, into its own `.tscn` scene.
- The user is learning, so explain new Godot concepts when you introduce them. A web or React/Angular comparison helps; the doc already compares scenes to components and exported properties to props.
- Files are UTF-8 with LF line endings (`.editorconfig`, `.gitattributes`). `.godot/` is generated cache and is ignored.

## Project settings to know

- The renderer is **Compatibility** (`gl_compatibility`), which the web export in Milestone 6 needs. Avoid features that only work in Forward+ or Mobile.
- Physics uses Jolt. Stretch mode is `canvas_items` with `expand` aspect.
- `main.tscn` is the main scene. Edit `.tscn` and `project.godot` by hand only for simple, well-understood changes. The editor rewrites these files and assigns `uid`/`unique_id` values.

## Running

Godot 4.7.2 is installed at `C:\Program Files\Godot\` and is not on PATH. Use `Godot_console.exe` from a shell so its output appears in the terminal. `Godot.exe` is the GUI build.
- Run the game: `"/c/Program Files/Godot/Godot_console.exe" --path .`
- Run one scene: `"/c/Program Files/Godot/Godot_console.exe" --path . res://main.tscn`
- Open the editor: `"/c/Program Files/Godot/Godot_console.exe" --path . -e`
- Check that the project and scripts load (parse errors appear in the output): `"/c/Program Files/Godot/Godot_console.exe" --headless --path . --editor --quit`
- Godot MCP tools (`mcp__godot__run_project`, `get_debug_output`, `stop_project`, `launch_editor`) with this folder as the project path.
- In the editor: F5 runs the main scene, F6 runs the scene that is open.

Running the whole game needs `application/run/main_scene` set in `project.godot`. Lesson 1.1 sets it when the user presses F5 and picks **Select Current**.

The project has no tests, linter or build step.

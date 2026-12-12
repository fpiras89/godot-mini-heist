# Mini Heist lessons

These lessons build Mini Heist step by step. Each lesson ends with something you can run.
Target: Godot 4.7.x (standard build), 2D top-down, typed GDScript.

## Milestone 1: Arcade warm-up

You move a thief with WASD, grab 5 loot items, avoid guards on fixed patrol paths, and reach the
exit before time runs out. It is tiny and top-down, and it previews stealth, so nothing you learn
here is wasted.

**Playable result:** start, play, get caught or escape, restart.

| # | Lesson | You build | Key concepts | Exercise |
| --- | --- | --- | --- | --- |
| 1.1 | [Editor and first scene](1.1-editor-and-first-scene.md) | New project, a sprite on screen, run the game | Nodes, scene tree, scenes, Inspector, running a scene | Change the window size and background colour |
| 1.2 | [Player movement](1.2-player-movement.md) | Thief that walks with WASD and slides along walls | CharacterBody2D, Input Map, \_physics\_process, move\_and\_slide | Add a sprint key; try acceleration and compare the feel |
| 1.3 | [Loot as a reusable scene](1.3-loot-scene.md) | Loot scene placed 5 times; the counter goes up on pickup | Scene instancing, Area2D, signals (body\_entered), groups | Make one loot item worth double |
| 1.4 | [Patrolling guards](1.4-patrolling-guards.md) | Guards walking fixed paths; touching one = caught | Path2D, PathFollow2D, collision layers and masks | Two guards with different speeds and paths |
| 1.5 | [Game loop and UI](1.5-game-loop-and-ui.md) | Main scene, HUD with loot and timer, win/lose screen, restart | Main scene, CanvasLayer, Label, Timer, reload\_current\_scene | Add a best-time record that survives restarts in one session |
| 1.6 | [Design pass](1.6-design-pass.md) | A tuned, slightly juicy version | Core loop, difficulty tuning, feedback, Tween, AnimatedSprite2D, AudioStreamPlayer | 3 playtests with friends; change one thing after each |

## More

- [Companion videos](companion-videos.md): two optional video tutorials (Italian and English), with timestamps mapped to the lessons.
- [Roadmap](roadmap.md): the later milestones, which build a separate, larger game.

The lessons put scenes and scripts at the project root (`res://player.tscn`). This repository
keeps them in `scenes/` and `scripts/` instead; the code is the same.

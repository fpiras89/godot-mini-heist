# Roadmap: milestones 2–6

Milestones 2–6 build a separate, larger stealth game; they are outlines for now and are not part of this repository.

# Milestone 2 — World and navigation

**Playable result:** the hero walks a tiled 3/4 map with a following camera; guards find their way around walls.

| # | Lesson |
| --- | --- |
| 2.1 | Tile map and walls (TileMapLayer) |
| 2.2 | Camera that follows the hero, with zoom |
| 2.3 | Guard pathfinding (NavigationAgent2D) |
| 2.4 | 3/4 view and Y-sorting |

# Milestone 3 — Hero control

**Playable result:** the hero aims at the mouse, crouches, hugs walls and hides in shadows.

| # | Lesson |
| --- | --- |
| 3.1 | Mouse aiming |
| 3.2 | Hero state machine: walk, run, crouch |
| 3.3 | Wall hugging |
| 3.4 | Visibility and shadow zones |
| 3.5 | 8-direction animations |

# Milestone 4 — Enemy AI

**Playable result:** guards see, get suspicious, raise the alarm and search for the hero.

| # | Lesson |
| --- | --- |
| 4.1 | Guard state machine |
| 4.2 | Vision cone and line of sight |
| 4.3 | Suspicion meter |
| 4.4 | Global alarm (autoloads) |
| 4.5 | Noise and search of the last known position |

# Milestone 5 — Combat and first mission

**Playable result:** one full mission: stealth, an objective, a final escape under fire, win and lose.

| # | Lesson |
| --- | --- |
| 5.1 | Hitscan shooting |
| 5.2 | Health, hitboxes and hurtboxes |
| 5.3 | Objectives, win and lose |
| 5.4 | Interiors: the roof fades out |
| 5.5 | Final escape as an action sequence |
| 5.6 | Save and load |

# Milestone 6 — Polish and ship

**Playable result:** a build on itch.io that a friend can play.

| # | Lesson |
| --- | --- |
| 6.1 | Blender pipeline for the final art |
| 6.2 | Audio |
| 6.3 | Juice: feedback that makes it feel good |
| 6.4 | Menus and options |
| 6.5 | Export for desktop and web, publish on itch.io |

# Optional — RTS layer

Start only after milestone 5; this is an outline, detailed when you get there. It reuses selection, orders and pathfinding from milestones 2–3.

**Playable result:** a skirmish map where you gather, build and train units against a simple AI.

| # | Lesson | You build | Key concepts |
| --- | --- | --- | --- |
| R.1 | Resources and gatherers | Workers that collect and return resources | Economy loop, worker state machine |
| R.2 | Building placement | Ghost preview, grid snapping, blocked cells | Grid logic, updating navigation at runtime |
| R.3 | Production queue | Buildings that train units over time | Queues, timers, UI progress bars |
| R.4 | Fog of war | Map hidden outside your units' sight | Visibility map, shader or tile-based fog (the one low-level topic) |
| R.5 | AI opponent | A scripted build order that attacks in waves | Scripted AI, simple utility decisions, difficulty levels |

---

[All lessons](README.md)

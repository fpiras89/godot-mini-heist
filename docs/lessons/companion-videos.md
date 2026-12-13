# Companion videos

Optional videos to watch alongside the lessons, with timestamps mapped to where each part fits in Milestone 1.

## Companion videos: Godot tutorial, parts 1–2 (Italian)

[Godot Tutorial - Come Creare un Gioco per PC e Telefono, PARTE 1](https://www.youtube.com/watch?v=06J0axFWEXU) by PitoneProgrammatore (17 min) builds "La Volpe Saltellante", an endless jumper. Watch it alongside lessons 1.1–1.2 as a second explanation of the same basics. Don't build the fox game too: it is a different genre and would split your focus. Part 2 (below) adds enemies, a score, game over and export.

### Part 1: player and scrolling world

| Time | In the video | Where it fits | Watch out |
| --- | --- | --- | --- |
| [0:45](https://www.youtube.com/watch?v=06J0axFWEXU&t=45) | Download Godot (no installer), create the project | 1.1 steps 1–2 | The video picks the **Mobile** renderer. Keep **Compatibility**: the web export needs it |
| [2:12](https://www.youtube.com/watch?v=06J0axFWEXU&t=132) | Viewport 135×240, portrait, stretch mode `viewport` | 1.1 exercise | A low-res pixel-art setup. Mini Heist keeps `canvas_items` + `expand` |
| [3:42](https://www.youtube.com/watch?v=06J0axFWEXU&t=222) | TextureRect background, **Anchor preset → Full Rect** | 1.5 (HUD layout) | TextureRect is a Control (UI) node. For a game-world background, a Sprite2D is more usual |
| [4:03](https://www.youtube.com/watch?v=06J0axFWEXU&t=243) | Hold the mouse wheel to pan the 2D view, scroll it to zoom | 1.1 | Lost in the canvas? Select a node and press F to frame it |
| [4:26](https://www.youtube.com/watch?v=06J0axFWEXU&t=266) | AudioStreamPlayer music with Autoplay and loop | 1.6 | Turn on Loop on the audio stream, or the music plays once |
| [5:39](https://www.youtube.com/watch?v=06J0axFWEXU&t=339) | AnimatedSprite2D: SpriteFrames from a 6×6 sprite sheet, `run` and `jump`, FPS, loop off for jump | 1.6 (optional walk animation for the thief) | Name the animations; code plays them by name |
| [6:34](https://www.youtube.com/watch?v=06J0axFWEXU&t=394) | **Rendering → Textures → Default Texture Filter → Nearest** for sharp pixel art | 1.1, once you use pixel-art assets | Without it, pixel art looks blurry |
| [7:24](https://www.youtube.com/watch?v=06J0axFWEXU&t=444) | CapsuleShape2D, a bit smaller than the sprite | 1.2 step 3, 1.4 | A smaller hitbox feels fairer. Use the same idea for guards |
| [7:59](https://www.youtube.com/watch?v=06J0axFWEXU&t=479) | **Basic Movement** template: gravity, jump, `move_and_slide` | 1.2 concepts | Platformer template. Mini Heist is top-down with no gravity, so 1.2 uses the empty template |
| [9:42](https://www.youtube.com/watch?v=06J0axFWEXU&t=582) | Input Map: a custom `click` action on the mouse button, plus **Pointing → Emulate Mouse From Touch** | 1.2 step 4 | You will need this again for click-to-move (milestone 2) and touch screens |
| [10:56](https://www.youtube.com/watch?v=06J0axFWEXU&t=656) | StaticBody2D floor with a WorldBoundaryShape2D (an infinite line) | 1.2 step 7 | A quick way to make an edge of the map |
| [11:18](https://www.youtube.com/watch?v=06J0axFWEXU&t=678) | Group Selected Nodes on the floor, so a drag moves the body and its collision shape together | 1.2–1.4 (walls, guards) | Children already move with their parent. The lock only stops you clicking a child and dragging it off its parent by mistake |
| [11:42](https://www.youtube.com/watch?v=06J0axFWEXU&t=702) | `$AnimatedSprite2D.play("jump")`; drag a node into the script to get its path | 1.3 (`_ready` order) | Better: cache it once with `@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D` |
| [12:24](https://www.youtube.com/watch?v=06J0axFWEXU&t=744) | TileMapLayer + TileSet from a tile sheet, Paint tool | Milestone 2 | Preview only. For walls, the TileSet also needs a physics layer |
| [13:43](https://www.youtube.com/watch?v=06J0axFWEXU&t=823) | `_ready` runs once, `_process` every frame, multiply speed by `delta` | 1.1–1.2 concepts | `position.x -= 100 * delta` = 100 px per second at any frame rate |
| [14:48](https://www.youtube.com/watch?v=06J0axFWEXU&t=888) | Reparent the ground under the background, so it scrolls with it | 1.1 concepts (scene tree) | A child's position is relative to its parent: move the parent and every child follows |
| [15:13](https://www.youtube.com/watch?v=06J0axFWEXU&t=913) | ParallaxBackground + ParallaxLayer, motion scale 0.2, mirroring 384 px | Not in Mini Heist | These nodes are deprecated. Use **Parallax2D** (`scroll_scale`, `repeat_size`). The scene tree menu has **Convert to Parallax2D** for old scenes |

The video's scene trees:

```
Game (Node)
├── ParallaxBackground          use Parallax2D instead
│   ├── ParallaxLayer (motion 0.2, mirroring 384)
│   │   └── Sfondo (TextureRect)
│   └── ParallaxLayer (mirroring 384)
│       └── Terreno (TileMapLayer)
├── MusicaDiSottofondo (AudioStreamPlayer, Autoplay)
├── Pavimento (StaticBody2D)
│   └── CollisionShape2D (WorldBoundaryShape2D)
└── Player (player.tscn instance)

player.tscn
Player (CharacterBody2D) + player.gd
├── AnimatedSprite2D (run, jump)
└── CollisionShape2D (CapsuleShape2D)
```

**Design note:** in endless runners (Flappy Bird, Temple Run, Chrome Dino) the world scrolls toward a player who stays in place. The player never travels, so there is no camera to follow, the world can repeat forever, and difficulty is just scroll speed. Mini Heist does the opposite: the thief moves through a fixed level, which is what you need for stealth.

### Part 2: enemies, score, game over, export

[Godot Tutorial - Come Creare un Gioco per PC e Telefono, PARTE 2](https://www.youtube.com/watch?v=JBXYaAe2V-s) (20 min) finishes the fox game and exports it to Windows and Android. Most of it lands in lessons 1.3–1.6 and milestone 6.

| Time | In the video | Where it fits | Watch out |
| --- | --- | --- | --- |
| [0:25](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=25) | Enemy scene: CharacterBody2D + AnimatedSprite2D + CircleShape2D, moving at the world's speed | 1.4 (guard scene) | Built like the player scene. Your guards follow a Path2D instead |
| [1:45](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=105) | VisibleOnScreenNotifier2D: its `screen_exited` signal calls `queue_free()` | 1.3 (`queue_free`) | Needed for things that spawn forever. Mini Heist has a fixed set of objects, so you can skip it |
| [2:58](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=178) | Drop the enemy into the Game scene as a direct child of the root, not under another node | 1.3 (placing loot), 1.4 (guards) | Under a moving parent it inherits that parent's movement and offset. Check the Scene dock indent after each drop |
| [3:24](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=204) | **Remote** tab in the Scene dock shows the live tree while the game runs | 1.3 | Use it to check that picked-up loot really leaves the tree |
| [3:48](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=228) | One value written in two scripts → a global constant in an autoload (**Project Settings → Globals**) | Lesson 4.4 | Right rule, early tool. In milestone 1 keep tunables as `@export` on one node and pass them down. Autoloads come in lesson 4.4 |
| [5:24](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=324) | `@export var enemy_scene: PackedScene`, then `instantiate()`, set `position`, `add_child()` | 1.3 (optional: spawn loot from code) | Instancing from code is the same as dragging a `.tscn` into the editor |
| [6:32](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=392) | Spawn position Vector2(152, 165), kept slightly above the floor | 1.3 (optional: spawn loot from code) | A body spawned overlapping another one gets pushed out or misses collisions. Spawn in free space |
| [6:55](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=415) | Spawning in `_process` makes 60 enemies a second → a **Timer** node (Autostart on, One Shot off, 1 s) and its `timeout` signal | 1.5 (Timer) | Use the Timer node instead of counting `delta` yourself |
| [8:13](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=493) | Second enemy by duplicating the scene; `Array[PackedScene]` + `pick_random()` | 1.4 exercise (two guards) | Duplicating a scene duplicates its script too. For guards, keep one scene and change `@export` values (speed, path) per instance |
| [8:30](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=510) | After duplicating, rename both the new scene and its root node, and rename the original to match | 1.3, 1.4 | Rename and move files inside the FileSystem dock, not in Explorer, so Godot updates every reference to them |
| [9:34](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=574) | Checks `name == "Aquila"` to raise the eagle 40 px (up = smaller y) | 1.4 | Node names are unreliable: Godot renames duplicates (`Aquila2`, `@CharacterBody2D@3`). Use a group or an exported property |
| [10:28](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=628) | Custom signal `colpito` on the player: after `move_and_slide()`, `get_last_slide_collision()`, emit if `collider is CharacterBody2D`; the Game script connects to it | 1.4 (caught by a guard) | Check `is_in_group("guards")`, not the type. An Area2D on the guard with `body_entered` (as in 1.3) is simpler |
| [11:39](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=699) | Game over: `Engine.time_scale = 0.1`, music `pitch_scale = 0.4`, `await get_tree().create_timer(...).timeout`, then `reload_current_scene()` | 1.5 (lose + restart), 1.6 (juice) | `time_scale` is global and survives the reload, so reset it to `1.0` first (the video does). `create_timer(2.0, true, false, true)` ignores time scale, so no multiplying |
| [13:28](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=808) | HUD: CanvasLayer + 3 Labels, **Theme Overrides → Fonts / Colors** (font shadow), anchors, game-over labels hidden | 1.5 | Same pattern as your loot and timer HUD |
| [14:00](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=840) | Hold Shift while dragging to move a node along one axis only | 1.5 (HUD layout) | Useful for lining up labels, loot and patrol points |
| [14:40](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=880) | Score Timer every 0.1 s: `score += 1`, `label.text = str(score)` | 1.5 | A fast-rising number feels rewarding. Your HUD shows loot and time left instead |
| [15:51](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=951) | Speed Timer: +1% world speed every second | 1.6 (difficulty) | A difficulty ramp. In Mini Heist the levers are guard speed, timer length and loot placement |
| [16:23](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=983) | **Editor → Manage Export Templates → Download and Install**; **Project → Export → Windows**, Embed PCK for one .exe | Milestone 6 | Add a Web preset too: it needs the Compatibility renderer you already use |
| [17:14](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=1034) | Android: OpenJDK (set JAVA\_HOME), Android SDK command-line tools, paths in **Editor Settings → Export → Android**, debug export → APK | Milestone 6 (optional) | The debug signature is fine for your own phone, not for a store release |
| [18:30](https://www.youtube.com/watch?v=JBXYaAe2V-s&t=1110) | Android preset shows an import error: click Fix Import | Milestone 6 (optional) | Android needs textures compressed for mobile GPUs; the button turns that on in Project Settings and reimports |

Part 2 adds these nodes and connections:

```
Game (Node) + game.gd
├── (part 1 nodes)
├── Player --colpito--> game.gd: slow motion, wait, reload
├── TimerNemico (Timer, 1 s, autostart) --timeout--> spawn a random enemy
├── TimerPunteggio (Timer, 0.1 s) --timeout--> score += 1
├── SpeedTimer (Timer, 1 s, autostart) --timeout--> speed +1%
└── HeadUpDisplay (CanvasLayer)
    ├── Punteggio (Label)
    ├── MessaggioFinale (Label, hidden)
    └── PunteggioFinale (Label, hidden)

nemico.tscn (aquila.tscn is a copy)
Nemico (CharacterBody2D) + nemico.gd
├── AnimatedSprite2D
├── CollisionShape2D (CircleShape2D)
└── VisibleOnScreenNotifier2D --screen_exited--> queue_free()
```

**Design note:** the game over is cheap juice. Slow motion, a lower music pitch and a short pause make losing feel like an event, not a glitch. Reuse it in 1.6 when a guard catches the thief.

## Companion video: Brackeys beginner tutorial (English)

[How to make a Video Game - Godot Beginner Tutorial](https://www.youtube.com/watch?v=LOhfqjmasi0) by Brackeys (1 h 17 min) builds a pixel-art platformer: a knight, coins, moving platforms, a slime enemy, a score, music and a Windows export. It covers nearly all of milestone 1 in one sitting, so watch each chapter next to the lesson in the table. Two things to translate as you go: the video uses Godot 4.2.1 with the Forward+ renderer (keep Compatibility), and its GDScript is untyped (add the types, as in the lesson scripts).

**Finished project:** [Brackeys/first-game-in-godot](https://github.com/Brackeys/first-game-in-godot) on GitHub has the complete project from the video (Godot 4.2, public domain). Compare your scenes with `coin.tscn`, `killzone.tscn`, `player.tscn` and `game_manager.gd` when a step is unclear. Its scripts are untyped and it uses the Forward+ renderer, so translate as you go.

| Time | In the video | Where it fits | Watch out |
| --- | --- | --- | --- |
| [5:00](https://www.youtube.com/watch?v=LOhfqjmasi0&t=300) | Folders `assets`, `scenes`, `scripts` in the FileSystem dock; drag a whole asset folder in from Explorer | 1.1 | Godot writes a `.import` file next to each asset. Commit both; `.godot/` stays ignored |
| [9:39](https://www.youtube.com/watch?v=LOhfqjmasi0&t=579) | AnimatedSprite2D → New SpriteFrames → add frames from a sprite sheet, 10 FPS, Autoplay on load | 1.6 (optional walk animation) | Name animations `idle` and `run`; code plays them by name |
| [11:35](https://www.youtube.com/watch?v=LOhfqjmasi0&t=695) | Default Texture Filter → Nearest so pixel art stays sharp | 1.1, once you use the pixel assets | Same tip as the Italian video at 6:34. Do it once, in Project Settings |
| [13:23](https://www.youtube.com/watch?v=LOhfqjmasi0&t=803) | Drag `player.tscn` into the game scene; Camera2D with zoom 4×4 | 1.2 (instance the player) | Mini Heist fits one screen, so it needs no camera yet. Add one only if the level grows past the viewport |
| [18:20](https://www.youtube.com/watch?v=LOhfqjmasi0&t=1100) | TileMap + TileSet (16 px tiles), paint a physics layer onto solid tiles only | Milestone 2 (walls) | The TileMap node is deprecated since 4.3. Use one TileMapLayer node per layer; the video's "layers" (41:13) become separate nodes |
| [22:42](https://www.youtube.com/watch?v=LOhfqjmasi0&t=1362) | Camera2D as a child of the player, Position Smoothing on; Limits (34:34) stop it at the level edge | Only if the level outgrows the screen | A child follows its parent for free: no follow code needed |
| [23:39](https://www.youtube.com/watch?v=LOhfqjmasi0&t=1419) | Moving platform: AnimatableBody2D + AnimationPlayer keyframing `position`, looped ping-pong | 1.4 (alternative) | Guards use PathFollow2D, which is easier to edit. An AnimationPlayer suits a sliding door or a sweeping laser |
| [25:47](https://www.youtube.com/watch?v=LOhfqjmasi0&t=1547) | Z Index 5 on the player so it draws in front of platforms | 1.3–1.4 (draw order) | Top-down games usually want Y Sort instead: see the tip in lesson 1.4 |
| [28:20](https://www.youtube.com/watch?v=LOhfqjmasi0&t=1700) | Coin scene: Area2D + AnimatedSprite2D + CollisionShape2D, `body_entered` connected in the Node dock, `queue_free()` | 1.3 | The same recipe as your loot scene |
| [33:02](https://www.youtube.com/watch?v=LOhfqjmasi0&t=1982) | Player on collision layer 2; the coin's mask set to 2 so only the player triggers it | 1.4 (layers and masks) | Name the layers in Project Settings → Layer Names → 2D Physics, so the Inspector shows "player", not "2" |
| [35:52](https://www.youtube.com/watch?v=LOhfqjmasi0&t=2152) | Killzone scene: Area2D, mask 2, a WorldBoundaryShape2D under the level, Timer (0.6 s, One Shot) | 1.4 (caught), 1.5 (lose) | A reusable "touching this loses" scene. Your guard's hitbox does the same job |
| [38:34](https://www.youtube.com/watch?v=LOhfqjmasi0&t=2314) | Node paths and `$Timer`; `@onready var timer = $Timer`; `get_tree().reload_current_scene()` on `timeout` | 1.5 | Type it: `@onready var timer: Timer = $Timer` |
| [40:23](https://www.youtube.com/watch?v=LOhfqjmasi0&t=2423) | Tidy the tree: plain Node containers named Coins, Platforms, Labels | 1.3 (put the 5 loot under a `Loot` node) | Containers do nothing at runtime; they just keep the Scene dock readable |
| [45:06](https://www.youtube.com/watch?v=LOhfqjmasi0&t=2706) | The game loop: `_process` every frame, multiply speed by `delta` | 1.1–1.2 concepts | Physics movement goes in `_physics_process`, as in lesson 1.2 |
| [48:32](https://www.youtube.com/watch?v=LOhfqjmasi0&t=2912) | Slime turns at walls with two RayCast2D nodes and `flip_h` | Milestone 4 (guard AI) | Raycasts are how guards will "see" later. Fixed paths are enough for now |
| [51:12](https://www.youtube.com/watch?v=LOhfqjmasi0&t=3072) | Death: `Engine.time_scale = 0.5`, remove the player's collider so it falls, reset `time_scale` to 1.0 before the reload | 1.6 (juice when caught) | `body.get_node("CollisionShape2D")` reaches into another scene's children. Give the thief a `caught()` function and call that instead |
| [53:00](https://www.youtube.com/watch?v=LOhfqjmasi0&t=3180) | Template walkthrough; swap `ui_left`/`ui_right` for custom actions `move_left`, `move_right`, `jump` | 1.2 step 4 | Same rule as 1.2: gameplay code uses your own Input Map actions, never `ui_*` |
| [56:15](https://www.youtube.com/watch?v=LOhfqjmasi0&t=3375) | `flip_h` from the direction sign; play `idle` or `run` from `velocity` | 1.6 (optional) | Top-down: flip on x only, or rotate the sprite toward `velocity` |
| [1:00:57](https://www.youtube.com/watch?v=LOhfqjmasi0&t=3657) | Label nodes placed in the world as hints; Theme Overrides → Fonts, Font Sizes, Colors | 1.5 | Labels in the world scroll with it; HUD labels go on the CanvasLayer |
| [1:02:51](https://www.youtube.com/watch?v=LOhfqjmasi0&t=3771) | GameManager: a plain Node (no position) holding `score` and `add_point()`; the coin calls it | 1.3, 1.5 (`main.gd`) | The coin calls up the tree. Mini Heist keeps "signal up": loot emits `collected` and Main listens |
| [1:04:51](https://www.youtube.com/watch?v=LOhfqjmasi0&t=3891) | Access as Unique Name → `%GameManager` finds the node wherever it sits in the scene | 1.5 (HUD labels) | Works only inside one scene. See the tip in lesson 1.5 |
| [1:07:46](https://www.youtube.com/watch?v=LOhfqjmasi0&t=4066) | AudioStreamPlayer music with Autoplay; Audio tab with Music (−12 dB) and SFX buses | 1.6 | Route every player to a bus, so one slider sets all music or all effects |
| [1:09:42](https://www.youtube.com/watch?v=LOhfqjmasi0&t=4182) | Music scene made an autoload, so it keeps playing across `reload_current_scene()` | Lesson 4.4 | Autoloads come later. In milestone 1 the music restarting on each retry is fine |
| [1:10:33](https://www.youtube.com/watch?v=LOhfqjmasi0&t=4233) | Pickup with AnimationPlayer: hide sprite, disable collider, play sound, then a Call Method track runs `queue_free()` after 1 s; a RESET track restores defaults | 1.6 (loot juice) | Fixes "the sound never plays because the node is already freed". See the tip in lesson 1.6 |
| [1:14:17](https://www.youtube.com/watch?v=LOhfqjmasi0&t=4457) | Export: download templates, Windows Desktop preset, Embed PCK, untick Export With Debug | Milestone 6 | The rcedit warning only means the .exe keeps the default icon. Add a Web preset too |
| [1:15:48](https://www.youtube.com/watch?v=LOhfqjmasi0&t=4548) | Ideas to extend: bigger level, particles on pickup, traps, a main menu, coyote time | 1.6 exercise | Most "traps" are the killzone again with a different shape |

**Design note:** the video's death sequence is a three-beat pattern worth copying for "caught by a guard": freeze control (remove the collider), slow time (`time_scale`), then restart after a short timer. The beat between losing and restarting is what lets the player understand what went wrong.

---

[All lessons](README.md)

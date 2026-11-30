# GMTK26 – Patrol (Godot 4 Game Jam Prototype)

# Theme - Count Down

![Gameplay](Assets/gameplayGIF/GIF_Gameplay.gif)

You can play the current build here: **[Patrol!! - itch.io](https://airall.itch.io/patrol)**

A top-down 2D stealth-puzzle prototype built in **Godot 4** with **GDScript** for GMTK Game Jam 2026.
You sneak through a patrolled facility, keep a countdown from running out, and solve a small tile-placement
puzzle at electric boxes to shut down power and take out the door generators that keep the exit locked.

> **Status: game jam prototype / work in progress.** The core systems are in place and interact with each other,
> but the project is not polished and has known bugs (see [Known Issues](#known-issues--technical-debt)).

> **Submission Note:** Withdrawn from GMTK Game Jam 2026 due to an export issue that prevented the project from being packaged into a playable build.

> **Development Note:** The tile-placement mini-game was originally developed as a standalone prototype before the jam and was subsequently integrated into this project

![Minigame](Assets/gameplayGIF/GIF_MiniGame_Gameplay.gif)

---

## Table of Contents

1. [Gameplay Overview](#gameplay-overview)
2. [Controls](#controls)
3. [Getting Started](#getting-started)
4. [Technical Highlights](#technical-highlights)
5. [Architecture](#architecture)
6. [Systems in Detail](#systems-in-detail)
7. [Project Structure](#project-structure)
8. [Known Issues & Technical Debt](#known-issues--technical-debt)
9. [Roadmap](#roadmap)
10. [Credits & License](#credits--license)

---

## Gameplay Overview

The goal is to reach the **end gate**. The gate is locked until **every door generator** in the level has been destroyed.

**Core loop**

1. **Move and avoid enemies.** Patrolling enemies follow routes between checkpoints. If one has line of sight to you,
   you lose a point of _reputation_ (you start with 3). Losing all of it is a game over.
2. **Beat the clock.** A 60-second countdown runs continuously. Reaching the next _checkpoint post_, in order,
   resets it. Running out of time is a game over. Returning to the first checkpoint also restores one reputation.
3. **Grab energy drinks.** A vending machine dispenses soda. Drinking one gives a temporary movement-speed boost
   (x1.75 for 10 seconds). Soda is also the "key" for the electric-box puzzle.
4. **Solve the electric-box puzzle.** Using an electric box opens a tile-based mini-game. Beat the score goal with a soda in
   your inventory and the nearby electrified stations are shut off for a cooldown, and nearby enemies are drawn to
   investigate the box.
5. **Destroy the door generators.** A special variant of the electric box, the _door generator_, is destroyed with the same
   puzzle. Once all of them are gone, the end gate opens and reaching it wins the game.

Supporting mechanics: **security cameras** (a 4-feed camera view), **safe zones** (brief immunity to detection), a
**file cabinet** with readable files, a **goal pointer** that points to the next checkpoint, and a tutorial and options menu.

### The tile mini-game

The mini-game is a grid of tiles loaded from a text file (see [Level format](#level-format)).

- Players place and remove tiles using the mouse, spending or earning **energy**. The energy cost or refund of each tile type
  is defined in `Globals/Constants.gd`.
- The **score is the number of empty cells that are fully enclosed**. Each time the board changes, a breadth-first
  flood fill starts from outside the grid. Any empty cell the fill cannot reach counts as enclosed area.
- When the score reaches the level's `goal`, the puzzle is complete.
- Some wall tiles are randomly **corrupted** each time a level loads. Corruption uses `FastNoiseLite` and a threshold,
  and corrupted walls are very expensive to remove.

---

## Controls

| Action                     | Input              |
| -------------------------- | ------------------ |
| Move                       | `W` `A` `S` `D`    |
| Use station / pick up item | `E`                |
| Use held item (drink soda) | `F`                |
| Drop held item             | `Q`                |
| Pause / back out of a menu | `Esc`              |
| Place tile (mini-game)     | Left mouse button  |
| Remove tile (mini-game)    | Right mouse button |
| Finish mini-game           | `Enter` or `E`     |
| Reset mini-game level      | `R`                |

Debug keys currently left in the project: `1` (reset the countdown), `2` (extend the countdown) and `K`
(destroy a door generator). These should be removed or put behind a debug flag for release.

Key rebinding is planned.

---

## Getting Started

**Requirements:** [Godot](https://godotengine.org/) **4.x** (the project is configured with feature version `4.7`, Forward+ renderer).

1. Clone or download this repository.
2. Open Godot, choose **Import**, and select `project.godot`.
3. Press **F5** to run. The main scene is set in the project settings.

Display settings: 960x540 viewport with viewport stretch mode. A **Web** export preset is included in `export_presets.cfg`.

---

## Technical Highlights

- **Architecture:** Signal-based event bus and reusable component composition.
- **Algorithms:** BFS flood fill for enclosed-area detection and scoring.
- **AI:** Enemy patrol systems, navigation and line-of-sight detection.
- **Graphics:** Seven custom CanvasItem shaders for procedural and animated effects.
- **Rendering:** Four simultaneous security camera feeds using SubViewports sharing the same World2D.
- **Data-driven design:** Resource-based puzzle levels loaded from external text files.

---

## Architecture

The project is organized around **signals, autoloads and small reusable components** rather than direct references
between scenes.

### Autoloads (global singletons)

| Autoload      | Responsibility                                                                                                                                                                                                                          |
| ------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `SignalHub`   | Central event bus. All cross-system events (checkpoints, reputation, mini-game start and finish, game over, camera and file UI) are declared here, each with an `emit_*` helper. Systems subscribe to the hub instead of to each other. |
| `GameManager` | Holds the list of mini-game levels and builds a level's `TileMapLayer` from its text file, including noise-based tile corruption.                                                                                                       |
| `Enums`       | Shared enums: tile types, tile property bitmasks, group IDs.                                                                                                                                                                            |
| `Constants`   | Tile atlas mapping, tile property flags, place and remove energy costs, tile size.                                                                                                                                                      |

### Design patterns used

- **Event bus (observer):** `SignalHub` decouples gameplay systems. For example, the electric box never calls the HUD,
  and the HUD never calls the checkpoint manager.
- **Component composition:** behaviors are small nodes attached to scenes, such as `AnimationComponent`,
  `DetectEnemyComponent`, `SwitchLayerComponent`, `UseItemComponent` and `UseStationComponent`.
- **Template-method base class:** `Station` defines `use()`, `enable()` and `disable()`. `ElectricBox`,
  `DoorGenerator`, `VendingMachine` and `Cams` extend it. A station flagged `_uses_electricity` can be shut off by electric boxes.
- **Data-driven levels:** mini-game levels are `Resource` files (`MiniGameLevel`) pointing at text grids, so new levels
  need no code.
- **Manager nodes:** small managers each own one concern (patrol routes, checkpoints, items, reputation).

### Signal flow example (electric box puzzle)

```
Player presses Use at an ElectricBox
  -> ElectricBox.use() picks a random level from its pool
  -> SignalHub.play_mini_game(level, energy)
  -> Main instantiates the MiniGame scene and hides the main HUD
  -> Player finishes -> SignalHub.mini_game_complete(result)
  -> ElectricBox (success + soda held): disables electric stations in range, alerts nearby enemies,
	 starts a cooldown timer, then re-enables the stations
```

---

## Systems in Detail

### Player (`Scene/Player/player.gd`)

`CharacterBody2D` with normalized 8-direction movement, a speed multiplier for the energy-drink buff, and an inventory limited to one item.
Tracks the nearest usable station and nearby items, and resolves a single "Use" press by choosing the closer of the two.
Locks movement while using a station or UI, and drives a shader-based goal pointer toward the next checkpoint.

### Enemies and patrolling

- `PatrolManager` collects `EnemyCheckpoint` markers, sorts them by ID, and spreads enemies evenly around the route at startup.
- `CommonEnemy` uses `NavigationAgent2D` for pathfinding, walks between checkpoints, pauses at each one, and sweeps its
  detection cone left and right (-60 to +60 degrees) before moving on.
- When an electric box is used, nearby enemies are sent to **investigate** its position.
- `DetectEnemyComponent` (an `Area2D` cone) casts a ray to the player. If the ray hits the player, the player has no immunity,
  and no wall is in between, one reputation point is removed.

### Reputation, checkpoints and the clock

- `RepManager`: 3 reputation points, a grace period between hits, and game over at zero.
- `CheckpointManager`: a 60-second timer, an ordered checkpoint list, and a rotating "next checkpoint" that the goal pointer follows.
- `SafeZone`: gives the player immunity while inside and for 1 second after leaving.

### Items

`ItemManager` holds a single item. Items can be picked up, dropped and used. The soda item gives a timed speed buff by multiplying
and later dividing the player's speed multiplier.

### Security cameras

The camera station shows four live feeds at once. Each feed is a `SubViewport` that shares the main world's `World2D`, so it
renders the same scene from different `Camera2D` nodes with no duplicated gameplay.

![Minigame](Assets/gameplayGIF/CameraViewports.gif)

### Mini-game (`Scene/MiniGame/`)

| Script                           | Role                                                                            |
| -------------------------------- | ------------------------------------------------------------------------------- |
| `miniGameMain.gd`                | Input handling, energy and goal UI, ending the game and reporting the result    |
| `addBlock.gd` / `removeBlock.gd` | Placing and removing tiles with bouncy scale tweens and sound                   |
| `calculateScore.gd`              | BFS flood fill that counts enclosed cells and paints the "current area" overlay |
| `mapManager.gd`                  | Caches one `TileMapLayer` per level                                             |
| `mapCoordsManager.gd`            | Lays out multiple level maps in rows and columns without overlap                |
| `stackLevelComponent.gd`         | Creates and attaches a level's map to the scene                                 |
| `resourceManager.gd`             | Tracks energy and score                                                         |

### Shaders (`Shaders/`, `Scene/CamLight/`)

| Shader                                                | Purpose                                                                       |
| ----------------------------------------------------- | ----------------------------------------------------------------------------- |
| `ObjectivePointer.gdshader`                           | Pulsing ring with a rotating arrow, drawn procedurally in the fragment shader |
| `CurrentArea.gdshader`                                | Animated scrolling stripes that mark the enclosed score area                  |
| `CeilingLight.gdshader`, `light_position.gdshader`    | Lighting effects for ceiling and camera lights                                |
| `outline.gdshader`, `Mask.gdshader`, `scale.gdshader` | Outline, masking and scale utility effects                                    |

### Level format

Each mini-game level is a text file in `Resources/MiniGame/LevelText/`. Each character is a tile type from `Enums.TILES_TYPES`:

| Value | Tile                            |
| ----- | ------------------------------- |
| `0`   | Empty / invisible placeholder   |
| `1`   | Grass (placeable and removable) |
| `2`   | Wall (can become corrupted)     |
| `3`   | Corrupted wall                  |
| `4`   | Current-score overlay           |

A `MiniGameLevel` resource (`Resources/MiniGame/Level/`) links the file with a `number`, `goal` and `corrupt_blocks`.
`Scene/MiniGame/LevelDesigner/levelDesigner.gd` is an `@tool` script that exports a hand-painted `TileMapLayer` to a level text file from inside the editor.

---

## Project Structure

```
.
├── Assets/            # Sprites (Aseprite sources), UI art, fonts, music, SFX
├── Classes/           # Custom Resource classes (File, Item, MiniGameLevel)
├── Globals/           # Autoloads: GameManager, SignalHub, Enums, Constants
├── Resources/         # Animations, tilesets, level resources, level text files, UI theme
├── Scene/             # Gameplay scenes and their scripts
│   ├── Player/ BasicEnemy/ Managers/ Components/
│   ├── ElectricBox/ (+ DoorGenerator/) EndGate/ VendingMachine/ Security/
│   ├── MiniGame/      # Tile puzzle: add/remove/score/map managers
│   ├── UI/ Tutorial/ FileCabinet/ Levels/ Main/ Sound/
├── Shaders/           # Canvas-item shaders
├── Tools/             # Shader testing scene
├── project.godot
└── export_presets.cfg
```

About 65 GDScript files (roughly 2,400 lines), 59 scenes and 7 shaders.

---

## Known Issues & Technical Debt

This is an honest list of what to fix next. Most of it is a result of the jam time limit.

- **Detection and the rep grace period are loosely coupled.** The enemy sound length is used to match the grace period
  instead of the rep manager exposing it. This is noted in a comment in `detectEnemyComponent.gd`.
- **Debug code left in.** There are `print` calls (including a full grid dump on every score update in
  `calculateScore.gd`) and debug input actions (`1`, `2`, `K`).
- **Static state that outlives a run.** `static` variables in GDScript last for the whole app session, not just one scene.
  Replaying goes through `change_scene_to_file`, so they are not reset. The main case is `DoorGenerator._num`, a counter
  incremented in `_ready()` that only decreases when a generator is destroyed. If a run ends with generators still standing,
  the next run starts with a stale count, and the "all generators destroyed" check (`_num < 1`) may never be reached.
  `MapManager` also keeps static references to map nodes across runs. Fix: reset these in `_ready()`, or move the state into a node or autoload.
- **Level loading is random per load.** Random seed is implemented in minigame but not applied in the main game.
- **No automated tests.**

---

## Roadmap

- [ ] Remove debug keys and `print` calls, or hide them behind a debug flag
- [ ] Give the rep grace period a single source of truth in `RepManager`
- [ ] Add a clean restart path that resets all static state
- [ ] Seeded corruption option for reproducible levels and easier testing
- [ ] Implement Keybinds

---

## Credits & License

- Code and design: **Arrol Cardoz**
- Code licensed under the **MIT License** (see `LICENSE`). Third-party assets remain subject to their respective licenses.
- **Third-party assets:** this repository contains music, ambience, sound effects and placeholder art.
- Sprites - Modern_Interiors_Free - https://limezu.itch.io/moderninteriors - res://Assets/
  -- Some sprites are made by me and others are from the above asset pack which I recolored it myself to fit the theme
  -- The mini games sprites are all made by me.
- Music - https://pixabay.com/music/main-title-documentary-music-195577/ - res://Assets/Sound/Music/
- SFX - https://sonniss.com/gameaudiogdc/ - res://Assets/Sound/SFX/

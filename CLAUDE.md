# my-first-game

Godot 4 game project. Language: GDScript only (no C#).

## Project style
- 2D pixel art, top-down or platformer
- Keep scenes small and focused — one scene per object type
- Use Godot signals for communication between nodes, not direct calls where possible
- All scripts go in `scripts/`, all scenes in `scenes/`, all assets in `assets/`

## Folder structure
```
my-first-game/
  assets/
    sprites/       # .png pixel art
    audio/         # .ogg/.wav
  scenes/          # .tscn scene files
  scripts/         # .gd GDScript files
  exports/         # HTML5 and other builds (gitignored)
```

## AI workflow
- Describe mechanic in plain English, Claude writes GDScript
- One script per node type
- Test in Godot editor after each change
- Export to HTML5 via Project > Export > Web for hosting

## Asset automation (Claude handles all of this)
- New images go to `graphics_temp/` or `Downloads/` — Claude copies them to `laboratory-of-death/assets/sprites/`
- After copying, Claude runs `mcp__godot-mcp__launch_editor` to import assets, waits 10s, then checks `.godot/imported/` to confirm
- Claude uses `mcp__godot-mcp__run_project` and `get_debug_output` to test after every change
- User never needs to manually copy files, open the editor, or run the project

## Godot project path
- Project lives at: `C:\dev\games\my-first-game\laboratory-of-death`
- Godot exe: `C:\dev\tools\Godot\Godot_v4.7-stable_win64.exe`
- Assets go in: `laboratory-of-death/assets/sprites/`

## Hosting
- HTML5 export goes to a static host (GitHub Pages or existing nginx server)

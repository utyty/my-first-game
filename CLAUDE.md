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

## Hosting
- HTML5 export goes to a static host (GitHub Pages or existing nginx server)

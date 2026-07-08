# Laboratory of Death — Game Design Document

## Overview
- **Engine:** Godot 4.7 (GDScript only)
- **Genre:** 2D Side-scrolling Horror / Survival
- **Player character:** Scratch Cat (small orange cat, lab coat)
- **Current scope:** Level 1 (LAB) — Rooms 1 and 2

---

## Story Summary
You are a new scientist at Blackstone Research Laboratory.
You press a button marked DO NOT PRESS.
Specimen-20654 escapes. Lockdown begins. Survival chance: 3%.
Collect 4 key cards to escape.

---

## Controls
| Key | Action |
|-----|--------|
| A / D or Arrow Keys | Move left / right |
| E | Interact (doors, notes, hiding spots) |
| M | Swing Monster Shatter (3 uses, breaks) |
| CARD | Use key card on door |
| ESC | Pause |

---

## Player Stats
- **Health:** 3 hits before death (shown as 3 hearts)
- **Sanity:** 0–100, starts at 100
  - 60 → screen vignette darkens
  - 30 → hallucinations start
  - 0 → Secret Entity spawns immediately
- **Sanity drops when:** near entity, in darkness, seeing dead body, hearing sounds
- **Hiding:** Press E near desk / locker / crate to hide. Entities cannot see you while hidden.

---

## Weapons / Items
### Monster Shatter
- Spiked metal mace
- Press M to swing
- Deals 1 hit of damage to Entity 1 (3 HP total — 3 hits kills it)
- **3 uses only**, then it breaks (matches the 3 HP, so a clean kill uses up the whole weapon)
- Found in Room 1, must be picked up before releasing Entity 1
- Sprite: `graphics_temp/MonsterShutter.png`

### Key Cards
- 🔴 Red — unlocks door from Room 2 to Room 3
- 🔵 Blue — unlocks Room 3 to Room 4
- 🟡 Yellow — unlocks Room 4 to Room 5
- ⚫ Master — unlocks final escape door
- Press [CARD] near door to use
- Sprite: `graphics_temp/KeyCard_shatter.png` (key card section)

---

## Level 1 — LAB

### Room 1: Main Lobby / Entrance
- **Visual:** Dark reception desk, flickering lights, green slime on floor, Blackstone sign
- **Entities:** None at start. Entity 1 appears after player reads sticky note #3
- **Interactables:**
  - Sticky Note 1: "Welcome. Follow experiment instructions exactly."
  - Sticky Note 2: "Do NOT open the containment chamber."
  - Door to Room 2: Unlocked from the start
- **Hiding spots:** Reception desk, supply closet
- **Atmosphere:** Flickering lights, distant alarm beeps

### Room 2: Experiment Chamber
- **Visual:** Large glowing green containment tube (Specimen-20654 inside), control panel, DO NOT PRESS button
- **Entities:** Entity 1 spawns here after player presses button
- **Interactables:**
  - Control Panel → DO NOT PRESS button (triggers containment breach cutscene)
  - Monster Shatter weapon (on shelf, collectible)
  - Red Key Card (dropped by Entity 1 when stunned, or found in locker)
  - Sticky Note 3: "Experiment 20654 — Do not make eye contact."
- **Hiding spots:** Lab bench, large crate behind tube
- **Atmosphere:** Green glow from tube, hissing sounds, alarm after button press

---

## Entities

### Entity 1 — Specimen-20654
- **Color:** Bright green, slime drips
- **Eyes:** 5 glowing radioactive eyes
- **Spawn:** Green portal (Room 2, after button pressed)
- **Speed:** Slow
- **Abilities:**
  - Leaves slime trail that slows player
  - Hears footsteps from far away
  - Splats into puddle when stunned
- **Weakness:** Monster Shatter (stuns 5 sec)
- **Drops:** Red Key Card
- **Sprite:** `graphics_temp/Entity1_correct.png`

### Entity 2 — The Melted Scientist
- **Color:** Orange/brown, melted flesh, scientist goggles still visible
- **Spawn:** Orange portal (Room 3+)
- **Speed:** Fast (faster than Entity 1)
- **Abilities:**
  - Climbs ceilings (side-scrolling — can appear above player)
  - Runs after player on sight
  - Monster Shatter does NOT work
- **Weakness:** Run and hide only
- **Sprite:** `graphics_temp/Entity2.png`

### Entity 3 — The Reaper
- **Color:** Pitch black, glowing ember/orange eyes
- **Spawn:** Giant dark portal (Room 4+)
- **Speed:** Fastest normal entity
- **Abilities:**
  - Places monster pits with staff
  - Opens enormous portals throughout lab
  - Turns off all lights when it appears
  - If you hear whispering — it already knows where you are
- **Sprite:** `graphics_temp/Entity3.png`

### Secret Entity — No Exit (3 Forms)
- **Trigger:** Sanity reaches 0 OR player touches Form 1
- **Form 1 — The Watcher:**
  - Pale white body, no mouth
  - Just stands and watches
  - Does nothing unless touched
  - Touching it triggers Form 2
- **Form 2 — The Hunter:**
  - Pitch black, red glowing eyes
  - Actively hunts player
  - If caught → dragged into nightmare version of lab
- **Form 3 — The Reaper:**
  - Pitch black, purple glowing eyes
  - Teleports short distances
  - Opens portals to cut off escape routes
  - Nearly impossible to escape
- **Sprite:** `graphics_temp/SecretEnity_3_forms.png`

---

## Room Connection Map (Level 1 only)

```
[Room 1: Lobby] ──── [Room 2: Experiment Chamber]
                              │
                         (Red Key Card)
                              │
                      [Room 3: Research Office]  ← future
                              │
                         (Blue Key Card)
                              │
                      [Room 4: Corridor to Level 2]  ← future
```

---

## Atmosphere / Visual Style
- Dark backgrounds, flickering point lights
- Green slime glow (Entity 1 areas)
- Orange/red glow (Entity 2 areas)
- Screen vignette that grows as sanity drops
- Screenshake on jump-scares
- Scratch Cat player sprite — small, pixel art, lab coat

---

## Audio (placeholder)
- Ambient: distant alarms, hum of machines, dripping
- Entity 1: wet squelching sounds, slime drips
- Entity 2: fast clicking/skittering on ceiling
- Entity 3: deep whisper, portal rumble
- Monster Shatter: heavy clang, then splat

---

## Files Reference
| Asset | Path |
|-------|------|
| Lab background reference | `graphics_temp/LAB_background4pic.png` |
| Entity 1 | `graphics_temp/Entity1_correct.png` |
| Entity 2 | `graphics_temp/Entity2.png` |
| Entity 3 | `graphics_temp/Entity3.png` |
| Secret Entity | `graphics_temp/SecretEnity_3_forms.png` |
| Key Cards + Monster Shatter | `graphics_temp/KeyCard_shatter.png` |

---

## Build Order (Level 1)
1. [x] Project folder structure + main scene
2. [x] Room 1 background + player movement
3. [x] Room 2 background + containment tube
4. [x] Sticky notes + interaction system
5. [x] DO NOT PRESS button + cutscene (feeding slot + button split into two interactables, alarm audio + light strobes)
6. [x] Entity 1 spawn + patrol + slime trail (+ 3-frame walk animation)
7. [x] Monster Shatter weapon — real pickup in Room 1, 3 uses = 3 HP off Entity 1, kills on the 3rd hit
8. [x] Red Key Card + door unlock — now drops on kill (not first stun); gates end of Room 4 → Level 2 (stub scene, real Level 2 not built yet)
9. [x] Sanity system + vignette effect (drains near an active entity)
10. [x] Hiding mechanic (present in all 4 rooms)
11. [x] Entity 1 cross-room pursuit — "delayed reappearance": 60% chance it follows into whichever room you enter next, arriving ~4s later from the side you came in
12. [x] Health/damage loop — 3 hearts, contact with Entity 1 costs one, 0 hearts triggers a GAME OVER screen and a full state reset back to Room 1

Note: progression actually shipped as a 5-ingredient collect-and-feed mechanic (see ControlPanel/FeedingSlot), not the pure key-card-only flow originally sketched above — the key card system still exists but currently gates the end of Room 4 rather than Room 2→3.

---

## Next Steps / Backlog
- [ ] Real Level 2 (currently a placeholder "Coming Soon" screen behind the Room 4 door)
- [ ] Alternative non-combat path: sneak/hide past Entity 1 to reach the Monster Shatter without fighting — currently the weapon sits in Room 1 before the fight even starts, so this is naturally possible already, but worth confirming it's not trivially guaranteed once Entity 1 can follow you back into Room 1.
- [ ] Tune the 60% follow-chance / 4s arrival delay for Entity 1 after real playtesting.
- [ ] True black-and-white desaturation for the Game Over screen (currently a black fade + red text) would need a shader.
- [ ] Alternative non-combat path: let the player sneak/hide past Entity 1 to reach the Monster Shatter (or escape) without ever fighting it directly. Needs a decision on whether the weapon's location requires walking near the entity or is reachable a safer way.

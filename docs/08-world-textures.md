# 08 — World, textures and vehicles

Most of the `update/` tree comes from **Liberty Drag-and-Drop — Faithful Complete Edition**. It is a curated texture/map/detail pack, not a set of independent mods you need to download one by one. This page documents what is there and how it affects memory.

## How the `update/` folder works

FusionFix loads `update/` as an overlay on top of the base game:

- `update\common\data\...` overrides data files (handling, timecyc, car groups, scenarios, …).
- `update\pc\...`, `update\TLAD\...`, `update\TBoGT\...` override episode files.
- Numbered folders (`0 Minor Mods`, `5a Vehicle Mods`, …) contain IMG archives and are mounted by the pack's registration files.

**Do not rename or reorder the numbered folders.** The archive's `gta.dat`/`images` registration points at those paths. If you move a pack, register it explicitly.

---

## Content map

| Folder | Size (approx.) | What it is |
|---|---|---|
| `0 Minor Mods` | 38 MB | Beta Bank of Liberty, IAP, minor props |
| `0 Relaxed Friendships IV` | 0.9 MB | friend-call frequency |
| `1 Potential Grim` | 41 MB | gang / ped behaviour |
| `1. VolumetricLights` | 3.1 MB | light-shaft geometry |
| `2a Props Restoration` | 10.7 MB | restored props |
| `2b Restored Vegetation` | 7.5 MB | vegetation |
| `2c Restored Graffiti` | 215 MB | graffiti textures |
| `3a Various Pedestrian Actions` | 0.5 MB | ped actions |
| `3b Restored Pedestrians` | 227 MB | cut pedestrians |
| `4 Higher Resolution Misc Pack` | 365 MB | misc HD textures |
| `5a Vehicle Mods` | 78 MB | **texture-only vehicles** (IV ~50 MB, TLAD 15 MB, TBoGT 14 MB) |
| `5b GTAIV.EFLC.CityPlates` | 112 MB | city plates |
| `6 Characters Fixes` | 421 MB | character model fixes |
| `6a Character Texture Overhaul` | 444 MB | character textures |
| `6b Remastered Protagonists` | 3 MB | protagonist props |
| `7 Console Visuals` | 122 MB | console assets |
| `8 Better Vegetation` | 31 MB | tree LODs + grass |
| `9 Project Glass` | 274 MB | glass |
| `10 More Visible Interiors` | 146 MB | interiors |
| `GTAIV.EFLC.FusionFix` | 162 MB | FusionFix images |
| `Liberty Restored` | 4.3 MB | player props |
| `LTA Subway Overhaul` | 35 MB | subway |
| `ModernPhone` | 0.4 MB | iFruit phone model |
| `MoveImprove` | 1.4 MB | animation assets |
| `Neon City` | 0.5 MB | neon signs |
| `Project Birds` | 2.3 MB | birds |
| `VanillaHighResRoads` | 1.85 GB | 2× road textures |
| `Various Fixes` | 2.1 GB | map/LOD/WPL fixes |

The big three are **Various Fixes**, **VanillaHighResRoads** and the character packs. They are the reason the install is ~28 GB and the reason streaming pressure matters.

---

## Vehicles

### Working: texture-only pack

```
update\5a Vehicle Mods\IV_Vehicle_Pack.img            49.46 MB
update\5a Vehicle Mods\IV_TLAD_Vehicle_Pack.img       14.86 MB
update\5a Vehicle Mods\IV_TBOGT_Vehicle_Pack.img      13.85 MB
update\5a Vehicle Mods\ResizedBlista.img               0.40 MB
update\5a Vehicle Mods\SchottlerParkedVehicleFix.img   0.09 MB
```

The IV pack contains **138 WTDs and no WFT models**. It replaces textures inside existing vehicles; it never adds a model. That is why it loads.

### Not working: model packs

| Pack | Size | Result |
|---|---|---|
| GCU | 191.7 MB | crash at `GTAIV.exe+0x679651` during world build |
| GTAMEN00 | 223.5 MB / 121.8 MB curated | same crash |

The correct install path for a **full** model archive is `update\pc\models\cdimages\vehicles.img` (it overrides the base). The packs crash there too. The cause is the traffic/data references to add-on or missing models, not the IMG container:

- booting with the pack's data but no pack IMG still crashes
- a texture-only pack with the same install path works
- SISCO reduces the car budget to ~40–112 MB under pressure, so a 200 MB model archive is also over budget

**Do not add a `vehicles.img` model archive, `vehicles.ide` replacement, or pack `cargrp.dat`/`popcycle.dat`.**

---

## HD map, radio and UI textures

| Content | Files | Size |
|---|---|---|
| HQ Chromatic Map 1.2 | `update\pc\models\cdimages\radar.img`, `frontend_360.wtd`, `frontend.wtd` (TLAD/TBoGT) | 18 MB + |
| Expanded menu map | `update\common\data\frontend_pc.dat` + TLAD copy | small |
| Colored radio | `update\*\pc\textures\radio_hud_*.wtd` | small |
| HD weapons | `update\pc\models\cdimages\weapons.img` + `hud.wtd` ×3 | 7 MB + |
| iFruit | `update\pc\textures\ifruit_*.wtd` | ~20 MB |
| City plates | `update\pc\textures\libertycityplates.wtd` + `5b` IMGs | 112 MB |

### The `weapons_HQspec` conflict

The base archive ships:

```
update\4 Higher Resolution Misc Pack\weapons_HQspec -deleteifyouhaveweaponmods.img
```

The name is the instruction: if you installed the HD weapons pack, delete or rename this file. Otherwise it can override the HD weapon textures.

---

## Characters

Three character layers stack:

1. **Characters Fixes** — model/animation fixes.
2. **Character Texture Overhaul (CTO) 1.3** — high-res character textures.
3. **Remastered Protagonists 4.1** — Niko/Luis/Johnny heads and hands.

They are additive but heavy (~870 MB). If you need memory back, these are the first safe cut after the road pack.

---

## Roads, glass, vegetation

| Pack | Effect | Memory cost |
|---|---|---|
| VanillaHighResRoads | 2× road textures | 1.85 GB |
| Project Glass | glass shaders/textures | 274 MB |
| Better Vegetation | tree LODs + grass | 31 MB |
| Console Visuals | console models/textures | 122 MB |
| Various Fixes | map/LOD/WPL repairs | 2.1 GB |

`VanillaHighResRoads` is the largest single visual win per MB on a 1440p display, and also the largest streaming cost. If SISCO is braking the budget constantly, remove `VanillaHighResRoads` first.

---

## Audio content

```
update\pc\audio\sfx\RADIO_RESTORATION.rpf      645 MB
update\pc\audio\sfx\resident.rpf                94 MB
update\pc\audio\sfx\streamed_vehicles.rpf       28 MB
update\pc\audio\sfx\police_scanner.rpf          12 MB
update\TLAD\pc\audio\sfx\RR_EP1_SFX.rpf        212 MB
update\TBoGT\pc\audio\sfx\RR_EP2_SFX.rpf        283 MB
```

SISCO reports 48 engine sound slots and a 152 MiB audio heap.

---

## Memory rules of thumb

| Action | Cost |
|---|---|
| Texture-only vehicle pack (78 MB) | safe |
| Full vehicle model archive (200 MB) | crashes / over budget |
| 2× roads | ~1.85 GB of texture data; big streaming pressure |
| Character overhauls | ~870 MB; moderate |
| Extra IMGs in `update/` | each one competes for the 4 GB address space |

SISCO starts at a 4000 MB world budget and brakes itself down under pressure. In the reference session it went **4000 → 1346 → 1218 → 1090 → 962 → 800 MB**, with the car budget falling from **200 MB to 40 MB**. That is the real limit no matter what the card has.

If you see missing textures, late LODs or a crash after 15+ minutes:

1. Lower Vehicle Density (44 → 30).
2. Lower View/Detail Distance (49 → 40).
3. Remove `VanillaHighResRoads`.
4. Remove `6a Character Texture Overhaul` / `6 Characters Fixes`.

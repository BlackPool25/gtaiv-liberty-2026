# 05 — Audio and weather

## Project Thunder CE 1.9

Source: <https://www.nexusmods.com/gta4/mods/1566> · <https://github.com/matiaselebi/ProjectThunderCE>

Files:

```
plugins\ProjectThunderCE.asi
plugins\ProjectThunderCE.ini
plugins\ProjectThunderCE\Audio\
plugins\ProjectThunderCE\Thunder\
plugins\ProjectThunderCE\Data\
```

It is a standalone `.asi` port of Project Thunder IV — no IV-SDK, ScriptHook or ClonksCodingLib required. It adds branching bolts, directional thunder with real sound delay, interior muffling, ground-strike explosions, substation blackouts and ped reactions.

### Live tuning

| Section | Key | Value | Why |
|---|---|---|---|
| `[General]` | `Enabled` | 1 | on |
| `[General]` | `AllowLightningBoltsInCutscene` | 1 | keep |
| `[LightningBolt]` | `SpawnChancePercentageBeginning` | **2** | storm starts slowly |
| `[LightningBolt]` | `SpawnChancePercentageOngoing` | **5** | ~one bolt / 25 s at peak (was 15 %) |
| `[LightningBolt]` | `SpawnChancePercentageEnding` | **1.5** | storm fades |
| `[LightningBolt]` | `BranchSpawnChance` | **0.8** | simpler bolts |
| `[LightningBolt]` | `StayOnScreenMaxMs` | **400** | short flash (was 1000) |
| `[LightningBolt]` | `RestrikeChance` | **20** | fewer flicker repeats (was 50) |
| `[LightningBolt]` | `MinSize` / `MaxSize` | 35 / 500 | unchanged |
| `[LightningBolt]` | `ColorRGB` | 0.766, 0.9, 1.0 | cool white-blue |
| `[Light]` | `Intensity` / `Range` | 0.003 / 700 | unchanged |
| `[Sky]` | `LightUpClouds` | 1 | clouds flash |
| `[Sound]` | `Volume` | **0.45** | master level (was 0.9) |
| `[Sound]` | `InteriorMuffle` | **0.30** | the "ears covered" effect (was 0.9) |
| `[Sound]` | `DistantMuffle` | **0.30** | distant thunder cracks instead of humming (was 1.0) |
| `[Sound]` | `LowerVolumeWhenInInterior` | **0.20** | quieter indoors |
| `[Sound]` | `DistantVolume` | **0.30** | distant strikes pushed back |
| `[Sound]` | `MaxDelaySeconds` | **8** | shorter tail (was 12) |
| `[Sound]` | `SpeedOfSound` | 343 | real delay |
| `[Explosion]` | `MinDistanceToPlayer` | **120** | no ground blast within 120 m (was 35) |
| `[Rumble]` | `Strength` / `MaxDistance` | **0.45 / 600** | no constant controller shake (was 1.0 / 1200) |

Other sections are stock: sparks 1.0, radio static 0.6 / 800 m, water 1.0, generators 0.8, dogs 0.2, distant lightning 4000 m, echo 1.0.

### In-game menu

`Ctrl+F7` opens the Project Thunder menu. It can force a storm, a close bolt, distant bolts or a blackout.

> If you force a storm, return to normal weather in the menu **before saving**. A forced storm is not part of the save's weather state and can leave the save in a strange sky.

### Tuning

| Symptom | Change |
|---|---|
| Still too many bolts | `SpawnChancePercentageOngoing` 5 → 2 |
| Too quiet | `Volume` 0.45 → 0.60 |
| Still muffled indoors | `InteriorMuffle` 0.30 → 0.15 |
| Ground blast annoying | `CreateExplosions = 0` (or raise `MinDistanceToPlayer`) |
| Flash too long | `StayOnScreenMaxMs` 400 → 250 |

Changes load at game start. Backup: `plugins\ProjectThunderCE.ini.bak`.

---

## Rain

**Fusion Rain Droplets** (`plugins\GTAIV.FusionRainDroplets.asi`) handles screen droplets and refraction. Live values:

```ini
Enabled = 1
MinSize = 2
MaxSize = 4
MaxDrops = 1500
MaxMovingDrops = 1500
EnableGravity = 1
Refractions = 1
SpeedAdjuster = 1
MoveStep = 0.4
DropBlur = 0
BloodDrops = 0
ForceRain = 0
```

The rain texture is `update\pc\textures\fx_rain.wtd`; the shader is `update\common\shaders\win32_30\gta_rmptfx_raindrops.fxc`.

If droplets are too busy: lower `MaxDrops`/`MaxMovingDrops` to 900. If they are too sparse: raise `MaxSize` to 5.

---

## Radio

**Radio Restoration** is installed as:

```
update\pc\audio\sfx\RADIO_RESTORATION.rpf   (~645 MB)
```

It restores songs cut from the PC release. It replaces the radio stream archive; keep it paired with the base pack's `resident.rpf` and `streamed_vehicles.rpf` (which are also in `update\pc\audio\sfx\`).

`update\pc\audio\config\waveslots.xml` raises the engine sound slots. SISCO reports **48 engine sound slots** in use (the game's own file has 15) and an audio heap of 152 MiB.

---

## Audio-related settings outside the mods

- SISCO raises audio slots automatically; there is no INI.
- Gunplay and Liberty Loadout add their own sounds (`LibertyLoadout\sounds\`, `Gunplay` built-ins). Do not delete those folders when updating.
- iFruit has its own key/ring sounds; they are part of `iFruitOS.cs`.

---

## Quick check after a fresh install

1. Start a thunderstorm (`Ctrl+F7` in Project Thunder).
2. Confirm the bolt is a sharp flash, not a 1 s white-out.
3. Go indoors; thunder should be quieter but still audible, not "hands over ears".
4. Drive in rain; droplets should refract and run, not freeze.
5. Tune a radio station; the restored songs should play.

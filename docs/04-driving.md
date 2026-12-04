# 04 — Driving: handling V9

V9 is a **feel-first** model for cars **and bikes**, generated from the game's stock values by `scripts/handling-v9.ps1` and written to the three `update\...\handling.dat` files.

The target:

- high mechanical grip with a **plateau** at the limit
- neutral balance that **rotates a little, then grips**
- **no snap oversteer and no high-speed skid**
- strong but **progressive** brakes
- less body roll and less bump-launch, without making the car skate
- bikes that actually turn, lean and stay planted
- unchanged top speed, power, gears, mass and damage

V9 is a revision of V8 based on driving feedback: the cars still skidded at 100 fps, and bikes were untouched.

---

## The file layout (37 columns)

`handling.dat` car rows are whitespace-separated. Zero-based indices:

| Idx | Label | Meaning | V9 touched |
|---|---|---|---|
| 0 | A | handling name | no |
| 1 | B | mass (kg) | no |
| 2 | C | drag multiplier | no |
| 3 | D | percent submerged | no |
| 4 | E | CoM X | no |
| 5 | F | CoM Y (front/rear) | no |
| 6 | G | CoM Z (height) | **yes** |
| 7 | Tt | drive bias (0 RWD, 1 FWD) | no |
| 8 | Tg | gears | no |
| 9 | Tf | drive force | no |
| 10 | Ti | drive inertia | no |
| 11 | Tv | max velocity | no |
| 12 | Tb | brake force | **yes** |
| 13 | Tbb | brake bias (front share) | **yes** |
| 14 | Thb | handbrake force | **yes** |
| 15 | Ts | steering lock (degrees) | **yes** |
| 16 | Wc+ | traction curve max (peak grip) | **yes** |
| 17 | Wc- | traction curve min (sliding grip) | **yes** |
| 18 | Wc- | traction curve lateral (peak slip, degrees) | **yes** |
| 19 | Ws+ | traction spring delta max | **yes** (floor) |
| 20 | Wh | traction bias (front share) | **yes** |
| 21 | Sf | suspension force (spring rate) | **yes** |
| 22 | Scd | compression damping | **yes** |
| 23 | Srd | rebound damping | **yes** |
| 24 | Su | upper travel | **yes** |
| 25 | Sl | lower travel (negative) | **yes** |
| 26 | Sr | suspension raise | no |
| 27 | Sb | suspension bias | no |
| 28–31 | Dc/Dw/Dd/De | damage multipliers | no |
| 32 | Ms | seat offset | no |
| 33 | Mv | value | no |
| 34 | Mmf | model flags | no |
| 35 | Mhf | handling flags | no |
| 36 | Ma | animation group | no |

Engine facts that shaped the model:

- **Mass only matters in collisions.** It does not normalise spring or grip.
- There is **no player anti-roll bar**. Body roll comes from spring rate, damping and CoM height.
- `Wc+`/`Wc-` are **friction multipliers**; `Wc lateral` is the slip angle of peak grip in degrees.
- `Wh` is the **front share of traction**. Above 0.50 = more front grip = oversteer; below = understeer.
- `Tbb` is the **front share of braking**. 0.5 = equal, 0.65 = front-biased.
- `Ts` is in **degrees** (35 = 35°).

---

## The V9 model

### 1. Grip: a plateau

```
peak  = 0.30 × stock_peak  + 0.70 × class_peak
slide = peak × class_slide_ratio
```

`class_slide_ratio` is **0.86–0.91**. Stock is ~0.75–0.80, which is why stock cars snap when they let go. A high sliding fraction means the car keeps gripping after the peak — it rotates, then catches.

V9 also raises the peak itself ~5–8 % over V8:

| Class | V9 peak target | V9 slide ratio |
|---|---|---|
| super | 1.95 | 0.91 |
| sports | 1.90 | 0.91 |
| muscle | 1.74 | 0.89 |
| sedan | 1.66 | 0.91 |
| compact | 1.66 | 0.91 |
| SUV | 1.52 | 0.89 |
| van | 1.42 | 0.88 |
| truck | 1.28 | 0.86 |

### 2. Balance: per drivetrain

| Drivetrain | V9 target | Result |
|---|---|---|
| RWD (`Tt ≤ 0.2`) | **0.475** | more rear grip; no power-snap |
| AWD | **0.485** | neutral |
| FWD (`Tt ≥ 0.8`) | **0.500** | counters front wash |
| Muscle | +0.005 | a little rotation |

Final: `0.5 × stock + 0.5 × target`, clamped `0.44–0.56`.

V9 lowers the RWD target from V8's 0.490 to **0.475**. That is the specific fix for "sports cars oversteer at high speed". V8's uniform 0.50–0.52 was the original mistake; V9 goes further toward rear grip than V8.

### 3. Chassis: spring + damping + travel

```
spring = stock_spring × class_spring_mul
comp   = stock_comp   × class_comp_mul
reb    = max(stock_reb × 1.10, comp × class_reb_ratio)
Su     = stock_Su × class_su
Sl     = stock_Sl × class_sl
Ws+    = max(stock_Ws+, 0.18)
```

V9 **softens** the chassis relative to V8:

- spring multipliers **1.12–1.30** (V8: 1.16–1.42)
- compression **1.06–1.18** (V8: 1.08–1.26)
- rebound ratio **1.18–1.24** (V8: 1.30–1.40)

Why: too much spring and rebound makes the tyres skip over road imperfections and lose contact at 100 fps. The car feels "hard to turn, then skids". Softer springs + rebound keep the tyre loaded. Body roll increases slightly, which in GTA IV actually generates grip through suspension pressure.

### 4. Height: CoM Z

```
comZ = 0.25 × stock_comZ + 0.75 × class_comZ
```

Clamped `-0.34 … -0.12`. Most cars end at **-0.26 to -0.31**. V9 leaves the V8 heights essentially unchanged; the problem was damping, not height.

### 5. Brakes

```
brake = 0.25 × stock_brake + 0.75 × class_brake
bias  = 0.50 × stock_bias  + 0.50 × class_bias
```

V9 keeps V8's **0.52–0.64** brake force and 0.64 front bias. The pedal builds instead of snapping.

### 6. Steering

```
lock = 0.50 × stock_lock + 0.50 × class_lock
```

Cars stay at **34–35.5°**, trucks ~39.5°. V9 raises the car target by 1° over V8 (35 instead of 34) to help low-speed turn-in without making it twitchy.

---

## Class targets (V9)

| Class | Peak grip | Slide ratio | Slip ° | Spring × | Comp × | Rebound × comp | CoM Z | Brake | Bias | Lock | Su × | Sl × |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| super | 1.95 | 0.91 | 12.5 | 1.30 | 1.18 | 1.24 | -0.31 | 0.72 | 0.64 | 35 | 1.08 | 1.15 |
| sports | 1.90 | 0.91 | 12.5 | 1.28 | 1.16 | 1.24 | -0.30 | 0.70 | 0.64 | 35 | 1.08 | 1.15 |
| muscle | 1.74 | 0.89 | 12.5 | 1.28 | 1.16 | 1.24 | -0.30 | 0.66 | 0.63 | 35 | 1.06 | 1.12 |
| sedan | 1.66 | 0.91 | 12.5 | 1.30 | 1.16 | 1.24 | -0.30 | 0.66 | 0.64 | 35 | 1.08 | 1.15 |
| compact | 1.66 | 0.91 | 12.0 | 1.28 | 1.16 | 1.24 | -0.30 | 0.64 | 0.64 | 35 | 1.08 | 1.15 |
| SUV | 1.52 | 0.89 | 13.0 | 1.22 | 1.12 | 1.22 | -0.28 | 0.62 | 0.65 | 36 | 1.06 | 1.12 |
| van | 1.42 | 0.88 | 13.5 | 1.18 | 1.10 | 1.20 | -0.27 | 0.58 | 0.65 | 37 | 1.05 | 1.10 |
| truck | 1.28 | 0.86 | 14.0 | 1.12 | 1.06 | 1.18 | -0.26 | 0.52 | 0.64 | 39 | 1.04 | 1.08 |

Class is assigned by an explicit name map. Bikes get a separate model; see [14-bikes.md](14-bikes.md).

---

## Resulting examples

| Car | Grip | Slide | Spring | Rebound | CoM Z | Brake | Wbias |
|---|---|---|---|---|---|---|---|
| Admiral (sedan) | 1.20 → 1.52 | 0.95 → 1.39 | 1.6 → 2.08 | 1.0 → 1.44 | -0.20 → -0.275 | 0.22 → 0.55 | 0.473 |
| Banshee (sports) | 1.50 → 1.78 | 1.20 → 1.62 | 2.0 → 2.56 | 1.6 → 2.01 | -0.18 → -0.270 | 0.45 → 0.64 | 0.473 |
| Comet (sports) | 1.50 → 1.78 | 1.20 → 1.62 | 2.4 → 3.07 | 1.6 → 2.30 | -0.21 → -0.278 | 0.34 → 0.61 | 0.478 |
| Dukes (muscle) | 1.15 → 1.56 | 0.90 → 1.39 | 1.1 → 1.41 | 0.7 → 1.01 | -0.14 → -0.260 | 0.15 → 0.53 | 0.475 |
| Patriot (SUV) | 1.10 → 1.39 | 0.84 → 1.24 | 1.2 → 1.46 | 0.8 → 1.09 | -0.15 → -0.248 | 0.22 → 0.52 | 0.488 |
| Benson (truck) | 0.85 → 1.15 | 0.70 → 0.99 | 1.0 → 1.12 | 1.0 → 1.63 | -0.10 → -0.220 | 0.20 → 0.44 | 0.478 |

### V8 → V9 in one table

| Change | V8 | V9 | Why |
|---|---|---|---|
| Sports peak grip | 1.65 | **1.78** | more reserve at speed |
| Sports sliding grip | 1.42 | **1.62** | no cliff when it slides |
| Sports spring | 2.80 | **2.56** | let the tyre load |
| Sports rebound | 2.43 | **2.01** | stop skipping over bumps |
| RWD Wbias | 0.490 | **0.475** | stop high-speed oversteer |
| Steering lock | 34 | **35** | easier turn-in |
| Bikes | stock | **V9 bike model** | turns, leans, doesn't skid |

---

## Running the generator

Requirements: PowerShell 5.1, the stock files at:

```
%GAME%\common\data\handling.dat
%GAME%\TLAD\common\data\handling.dat
%GAME%\TBoGT\common\data\handling.dat
```

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\handling-v9.ps1 -Apply
```

Expected:

```
IV:   105 rows rewritten, 7 lean lines rewritten, 20 special rows restored to stock
TLAD:  23 rows rewritten, 16 lean lines rewritten, 0 special rows restored to stock
TBoGT: 17 rows rewritten, 7 lean lines rewritten, 7 special rows restored to stock
TOTAL: 145 rows, 30 lean lines
backup: ...\_BUILD\backup-handling-v9-<timestamp>
```

The script is idempotent: every run recomputes from the stock files.

---

## Tuning knobs (cars)

Edit `$classes` in `scripts/handling-v9.ps1`, then re-run.

| Symptom | Change |
|---|---|
| Still skids at high speed | raise `slide` 0.91 → 0.93; raise `grip` 0.04 |
| Rear still steps out | lower RWD Wbias target 0.475 → 0.465 |
| Won't rotate | raise RWD Wbias 0.475 → 0.485 |
| Still floats over bumps | raise `reb` 0.02–0.04 |
| Harsh / skips | lower `reb` first, then `comp` |
| Too much roll | raise `spring` 0.03–0.05 |
| Too stiff | lower `spring`, then `comp` |
| Tips over | lower `comz` 0.01 (stop at -0.34) |
| Brakes grabby | lower `brake` 0.03 |
| Turn-in lazy | raise `lock` 1–2 |

---

## Why no car model packs

Both tested packs — **GCU (191.7 MB)** and **GTAMEN00 (223.5 MB, 121.8 MB curated)** — crash at:

```
GTAIV.exe+0x679651   null model lookup
```

The cause is traffic/data references to add-on or missing models, not the IMG format. SISCO also brakes the car budget from 200 MB to ~40–112 MB under pressure. A texture-only pack works because it never adds a model.

The working setup:

```
update\5a Vehicle Mods\IV_Vehicle_Pack.img          (~50 MB, 138 WTDs, no WFT)
update\5a Vehicle Mods\TLAD\IV_TLAD_Vehicle_Pack.img
update\5a Vehicle Mods\TBoGT\IV_TBOGT_Vehicle_Pack.img
```

Do not add a `vehicles.img` model archive or replace `vehicles.ide`/`cargrp.dat`/`popcycle.dat` with pack data.

# 04 — Driving: handling V8

V8 is a **feel-first** handling model, not a realism conversion. It is generated from the game's stock values by `scripts/handling-v8.ps1` and written to the three `update\...\handling.dat` files.

The design target:

- high mechanical grip with a **plateau** at the limit, not a cliff
- neutral balance that **rotates a little, then grips**
- class-distinct cars (sports / muscle / sedan / SUV / van / truck)
- **no snap oversteer** on lift or power
- strong but **progressive** brakes
- less body roll and less bump-launch, without making the car skate
- unchanged top speed, power, gears, mass and damage

---

## The file layout (37 columns)

`handling.dat` car rows are whitespace-separated. Zero-based indices:

| Idx | Label | Meaning | V8 touched |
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
| 18 | Wc- | traction curve lateral (peak slip angle, degrees) | **yes** |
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

Key engine behaviours that shaped the model:

- **Mass only matters in collisions** (per the file's own documentation). It does not normalise spring or grip; a heavy car is not automatically stiffer.
- There is **no player anti-roll bar**. Body roll is controlled by spring rate, damping and CoM height.
- `Wc+`/`Wc-` are **friction multipliers**, not Newtons. `Wc lateral` is the slip angle of peak grip in degrees.
- `Wh` is the **front share of traction**. Above 0.50 = more front grip = oversteer; below = understeer. This is the opposite direction from what many old guides imply.
- `Tbb` is the **front share of braking**. 0.5 = equal, 0.65 = front-biased.
- `Ts` is in degrees in IV (35 = 35°), not the 0.1–2.0 scale of older GTA games.

---

## The model

### 1. Grip: a plateau

```
peak  = 0.30 × stock_peak  + 0.70 × class_peak
slide = peak × class_slide_ratio
```

`class_slide_ratio` is 0.82–0.87. Stock cars are around 0.75–0.80, which is why they snap when they let go. A high sliding-grip fraction means the car keeps gripping after the peak — it rotates, then catches.

### 2. Balance: per drivetrain

`Wh` target:

| Drivetrain | Target | Result |
|---|---|---|
| RWD (`Tt ≤ 0.2`) | 0.490 | mild understeer at the limit, no power-snap |
| AWD | 0.495 | neutral |
| FWD (`Tt ≥ 0.8`) | 0.510 | counters front wash |
| Muscle | +0.005 | a little more rotation |

The final value is `0.5 × stock + 0.5 × target`, clamped `0.44–0.56`.

V7 used **0.50–0.52 on every car**, which is why RWD cars felt tail-happy. V8 does not repeat that.

### 3. Chassis: spring + damping + travel

```
spring = stock_spring × class_spring_mul
comp   = stock_comp   × class_comp_mul
reb    = max(stock_reb × 1.10, comp × class_reb_ratio)
Su     = stock_Su × class_su
Sl     = stock_Sl × class_sl      (more negative = more droop)
Ws+    = max(stock_Ws+, 0.17)
```

Spring multipliers are +16 % to +42 %, not the +55 % that makes a car skip over bumps. Rebound is 1.30–1.40× compression, which is what stops the body floating back up after a bump. Droop travel is increased 8–15 % so the wheel follows dips instead of lifting the body.

### 4. Height: CoM Z

```
comZ = 0.25 × stock_comZ + 0.75 × class_comZ
```

Clamped to `-0.34 … -0.12`. Stock ranges from -0.05 to -0.32; most cars end up around **-0.27 to -0.31**. That is low enough to cut roll and bump-launch, but above the point where GTA starts spinning cars (below roughly -0.34).

### 5. Brakes

```
brake = 0.25 × stock_brake + 0.75 × class_brake
bias  = 0.50 × stock_bias  + 0.50 × class_bias
```

Stock brake force is 0.15–0.45. V7 used 0.82–0.85, which is close to an on/off switch. V8 lands at **0.52–0.64**, with a 0.64 front bias, so the pedal builds instead of snapping. ABS is already enabled on most cars through the model flags (`0x80` / `ABS_ALT_OPTION`).

### 6. Steering

```
lock = 0.50 × stock_lock + 0.50 × class_lock
```

Cars stay at **34–35.5°**, trucks at ~39.5°. The city turning circle is unchanged; the calm at speed comes from the chassis, not from starving the steering.

---

## Class targets

| Class | Peak grip | Slide ratio | Slip ° | Spring × | Comp × | Rebound × comp | CoM Z | Brake | Bias | Lock | Su × | Sl × |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| super | 1.78 | 0.87 | 11.0 | 1.42 | 1.26 | 1.40 | -0.32 | 0.72 | 0.64 | 33 | 1.08 | 1.15 |
| sports | 1.72 | 0.86 | 11.5 | 1.40 | 1.24 | 1.40 | -0.31 | 0.70 | 0.64 | 33 | 1.08 | 1.15 |
| muscle | 1.62 | 0.84 | 12.0 | 1.34 | 1.22 | 1.38 | -0.30 | 0.66 | 0.63 | 34 | 1.06 | 1.12 |
| sedan | 1.54 | 0.86 | 12.0 | 1.36 | 1.22 | 1.38 | -0.30 | 0.66 | 0.64 | 34 | 1.08 | 1.15 |
| compact | 1.54 | 0.86 | 11.5 | 1.34 | 1.22 | 1.38 | -0.30 | 0.64 | 0.64 | 34 | 1.08 | 1.15 |
| SUV | 1.42 | 0.85 | 12.5 | 1.27 | 1.16 | 1.35 | -0.28 | 0.62 | 0.65 | 36 | 1.06 | 1.12 |
| van | 1.32 | 0.84 | 13.0 | 1.22 | 1.12 | 1.33 | -0.27 | 0.58 | 0.65 | 37 | 1.05 | 1.10 |
| truck | 1.20 | 0.82 | 13.5 | 1.16 | 1.08 | 1.30 | -0.26 | 0.52 | 0.64 | 39 | 1.04 | 1.08 |

Class is assigned by an explicit name map in the script (sports, muscle, sedan, compact, SUV, van, truck). Bikes, boats, helicopters, planes, trains and novelty vehicles are **skipped**, and their rows are restored to stock.

---

## Resulting examples

| Car | Grip | Slide | Spring | Rebound | CoM Z | Brake | Bias | Wbias |
|---|---|---|---|---|---|---|---|---|
| Admiral (sedan) | 1.20 → 1.44 | 0.95 → 1.24 | 1.6 → 2.18 | 1.0 → 1.68 | -0.20 → -0.275 | 0.22 → 0.55 | 0.645 | 0.480 |
| Banshee (sports) | 1.50 → 1.65 | 1.20 → 1.42 | 2.0 → 2.80 | 1.6 → 2.43 | -0.18 → -0.278 | 0.45 → 0.64 | 0.645 | 0.480 |
| Dukes (muscle) | 1.15 → 1.48 | 0.90 → 1.24 | 1.1 → 1.47 | 0.7 → 1.18 | -0.14 → -0.26 | 0.15 → 0.53 | 0.640 | 0.483 |
| Patriot (SUV) | 1.10 → 1.32 | 0.84 → 1.13 | 1.2 → 1.52 | 0.8 → 1.25 | -0.15 → -0.248 | 0.22 → 0.52 | 0.650 | 0.493 |
| Benson (truck) | 0.85 → 1.10 | 0.70 → 0.90 | 1.0 → 1.16 | 1.0 → 1.83 | -0.10 → -0.22 | 0.20 → 0.44 | 0.620 | 0.485 |

---

## Running the generator

Requirements: PowerShell 5.1, the stock files present at:

```
%GAME%\common\data\handling.dat
%GAME%\TLAD\common\data\handling.dat
%GAME%\TBoGT\common\data\handling.dat
```

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\handling-v8.ps1 -Apply
```

Output:

```
IV:    98 rows rewritten, 27 special rows restored to stock
TLAD:   7 rows rewritten, 16 special rows restored to stock
TBoGT: 10 rows rewritten, 14 special rows restored to stock
TOTAL: 115 rows
backup: ...\_BUILD\backup-handling-v8-<timestamp>
```

Targets:

```
%GAME%\update\common\data\handling.dat
%GAME%\update\TLAD\common\data\handling.dat
%GAME%\update\TBoGT\common\data\handling.dat
```

The script is idempotent: every run recomputes from the stock files, so running it twice does not stack multipliers. To revert, copy the `backup-handling-v8-*` files back.

---

## Tuning knobs (edit the `$classes` table)

| Symptom | Change |
|---|---|
| Still snaps / spins at the limit | lower `slide` by 0.01–0.02 (e.g. sports 0.86 → 0.84) |
| Won't rotate, pure understeer | raise `Wbias` target by 0.005–0.01, or lower `slide` slightly |
| Tail steps out on power | lower `Wbias` by 0.01 on RWD; raise `slide` |
| Still floats over bumps | raise `reb` by 0.03–0.05 |
| Skips / harsh over bumps | lower `reb` first, then `comp` |
| Too much body roll | raise `spring` by 0.03–0.05 |
| Too stiff / jittery | lower `spring`, then `comp` |
| Tips over in fast corners | lower `comz` by 0.01 (stop at -0.34) |
| Brakes too grabby | lower `brake` by 0.03 |
| Brakes too weak | raise `brake` by 0.03 |
| Turn-in too sharp / twitchy | lower `slip` by 0.5 |
| Turn-in lazy | raise `slip` by 0.5 |

Change one thing at a time and re-run. The generator prints sample rows so you can inspect before applying.

---

## Why no car model packs

This is the most important driving lesson in the repo.

Both tested packs — **GCU (191.7 MB)** and **GTAMEN00 (223.5 MB, 121.8 MB curated)** — crash during/after the world build at:

```
GTAIV.exe+0x679651   null model lookup
```

The evidence points at **traffic/data references to add-on or missing models**, not at the IMG format:

- rebooting with the pack data but without its IMG still crashes
- a full `update\pc\models\cdimages\vehicles.img` is the correct override path, and it still crashes
- SISCO brakes the car budget from 200 MB down to ~40–112 MB under address-space pressure

A texture-only pack works because it replaces WTDs inside existing model archives and never adds a model. The working setup is:

```
update\5a Vehicle Mods\IV_Vehicle_Pack.img          (~50 MB, 138 WTDs, no WFT)
update\5a Vehicle Mods\TLAD\IV_TLAD_Vehicle_Pack.img
update\5a Vehicle Mods\TBoGT\IV_TBOGT_Vehicle_Pack.img
```

Do not add a `vehicles.img` model archive. Do not replace `vehicles.ide`/`cargrp.dat`/`popcycle.dat` with pack data.

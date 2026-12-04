# 14 — Bikes: feel, handling and sound

Bikes were the weak point of V8: they were left stock, and stock GTA IV bikes are stiff, slow to turn, and slide early. V9 gives them their own model. Two `.ivaud` engine banks were also replaced.

---

## Handling V9 (bikes)

Bikes are detected by the authoritative bike list (the `!` section), not by a model-flag guess. Each bike gets one of two profiles.

### Main line

| Target | Sport bike | Cruiser |
|---|---|---|
| Peak grip (`Wc+`) | **1.85** | **1.72** |
| Sliding grip (`Wc-`) | 0.90 × peak (**1.665**) | 0.89 × peak (**1.531**) |
| Peak slip angle | **12.0°** | **12.5°** |
| Spring (`Sf`) | **3.6** | **3.3** |
| Compression (`Scd`) | **2.2** | **2.1** |
| Rebound (`Srd`) | **2.7** | **2.6** |
| CoM Z | **-0.16** | **-0.14** |
| Brake force / bias | **0.72 / 0.80** | **0.66 / 0.78** |
| Steering lock | **42°** | **41°** |
| Bump / droop | **0.22 / -0.18** | **0.21 / -0.17** |
| Traction bias | **0.47** | **0.47** |

Compared with stock:

- grip up ~20–25 %
- sliding grip up ~25 %
- peak slip down from 14–18° to 12–12.5° (quicker, more predictable turn-in)
- spring and damping down ~10–20 % (the stock bikes are over-damped and skittish)
- more droop travel so the wheels stay down
- steering lock up 6–7° (stock 35°)
- CoM lower by 4–6 cm

### Lean data (`!` line)

| Column | Sport | Cruiser |
|---|---|---|
| LeanFwdForce | **5.5** | **4.5** |
| LeanBackForce | **5.5** | **4.5** |
| MaxLean | **46°** | **36°** |
| FullAnimLean | **40°** | **36°** |
| DesLean | **0.42** | **0.38** |
| StickLean | **0.25** | **0.24** |
| BrakeStabil | **-1.4** | **-1.2** |

This is what makes the bike actually lean into a corner instead of fighting the bars, while keeping the rear from stepping out.

### Which bikes

- **Sport:** NRG900, PCJ, Sanchez (special-cased), Bati/Bati2, Double/Double2, Hakuchou/Hakuchou2, Akuma, Vader, Diabo, Angel, Innov, Lycan, Nightbl, Revenant, Wolfs.
- **Cruiser:** Bobber, Faggio, Hellfury, Zombie, Daemon, Hexer, Wayfarer, PoliceB.

Bikes are tuned in all three files: IV (7), TLAD (16), TBoGT (7), plus 30 lean lines.

### Tuning knobs

Edit `scripts/handling-v9.ps1`, `$bikes` and `$leanSport` / `$leanCruiser`, then re-run.

| Symptom | Change |
|---|---|
| Still won't turn | raise `$bikes.*.lock` by 2–3, or `MaxLean` by 3–4 |
| Still slides | raise `slide` 0.90 → 0.92; raise `grip` 0.05 |
| Too twitchy | lower `lock` 2–3; raise `slip` 0.5 |
| Flips / low-sides | lower `MaxLean` 3–4; raise `CoM Z` 0.02 |
| Feels slow | raise `grip`/`slide` first; only then consider `Tf` |
| Brakes dive/lock | lower `brake` 0.04; lower `bias` 0.02 |

---

## Sound

Two engine banks were replaced inside `update\pc\audio\sfx\streamed_vehicles.rpf`:

| Bank | Used by | Source mod | Author |
|---|---|---|---|
| `1000_racebike` | NRG900 | **NRG900 Sport Sound** | Predrag_Nakic |
| `600_streetbike` | PCJ | **Classic Motorbike Sound (PCJ-600)** | Alester / A.R. Scorpion |

Sources:

- <https://www.gtainside.com/en/gta4/mods/192102-nrg900-sport-sound-mod/>
- <https://www.gtainside.com/gta4/bikes/motorcycles/208617-classic-motorbike-sound-pcj-600>

### How it was injected

The game maps a bike's engine sound from the **GameName** column in `vehicles.ide`:

| Vehicle | GameName | Bank |
|---|---|---|
| NRG900 | `NRG900` | `1000_racebike` |
| PCJ | `PCJ` | `600_streetbike` |
| Bobber | `BOBBER` | `chopper_1` |
| Hellfury | `HELLFURY` | `chopper_2` |
| Zombie | `ZOMBIE` | `chopper_1` |
| Sanchez | `SANCHEZ` | `sanchez` |
| Faggio | `FAGGIO` | `moped` |

`openrage` was used to write the new `.ivaud` bytes into the RPF:

```powershell
openrage --game "D:\Games\GTAIV-1.2.0.59" put `
  "1000_racebike.ivaud" `
  "pc/audio/sfx/streamed_vehicles.rpf/streamed_vehicles/1000_racebike"

openrage --game "D:\Games\GTAIV-1.2.0.59" put `
  "600_streetbike.ivaud" `
  "pc/audio/sfx/streamed_vehicles.rpf/streamed_vehicles/600_streetbike"
```

`openrage` writes into the `update` folder, which is what FusionFix loads. The original RPF is backed up at:

```
_BUILD\backup-bikesounds-20261204-073947\streamed_vehicles.rpf
```

Both replacements were extracted again and hash-checked against the source files:

| Entry | Bytes | SHA-256 |
|---|---|---|
| `1000_racebike` | 433,669 | `C37C7173…74A2FDB1` |
| `600_streetbike` | 337,920 | `1323AE55…3CA1D6F` |

### What changed in the RPF

```
before: 29,425,664 bytes
after:  30,197,760 bytes  (+772 KB)
```

RPF7 tolerates appended entries; the game reads it normally. If audio ever misbehaves, restore the backup and the stock sounds return.

### TLAD / TBoGT bikes

The Bati, Double, Hakuchou, Akuma and Vader use their **own** GameNames, so they keep their stock TLAD/TBoGT audio. The same `openrage put` method works on their banks (`bati`, `double`, `hakuch`, `akuma`, `vader`) if you want to replace them too. Do not rename their GameName just to borrow the NRG sound — that also changes the vehicle's displayed name.

### Cruisers

Cruisers still use the stock `chopper_1` / `chopper_2` banks. They are not broken; if you want a deeper custom chopper note, install one `.ivaud` into those entries with the same method.

---

## Test checklist

| # | Test | Pass |
|---|---|---|
| 1 | NRG900 at low speed | turns with light input; no bar-fighting |
| 2 | NRG900 at 100+ km/h | leans progressively; does not snap |
| 3 | Brake hard into a corner | front bites, rear stays in line |
| 4 | PCJ | turns and sounds like a street bike |
| 5 | Cruiser (Bobber/Hellfury) | stable, leans less, chopper sound |
| 6 | Curb / bump | no instant low-side |
| 7 | NRG sound | strong sport-bike note, no silence |
| 8 | PCJ sound | classic note, no silence |

If a bike is silent after the sound swap, restore the RPF backup first; that isolates audio format from handling.

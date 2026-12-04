# 10 — Verification

A rebuild is correct when the files, the configs and the logs agree. Work through this in order.

---

## 1. File presence

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-install.ps1 -GameDir "D:\Games\GTAIV-1.2.0.59"
```

It checks:

- `GTAIV.exe` version 1.2.0.59 and size
- required ASIs and scripts
- required config files
- key config values (frame cap, FSR, budgets, weapon wheel)
- the latest log lines for the five critical modules

Expected summary: `PASS` for every required item, with optional failures explained.

You can also compare against `reference/file-manifest.csv` (SHA-256 of every active plugin/script).

---

## 2. Expected log lines

### `GTAIV_d3d9.log`

```
info:  DXVK: v3.1.1
info:  Found config file: dxvk.conf
info:  AMD Radeon RX 7900 GRE
```

No repeated `err:` lines. OpenVR/OpenXR warnings are harmless.

### `DLSS-IV.log`

```
DLSS-IV build ... release
cfg: quality=1 (Quality) upscaler=1 (FSR) sharpness=0.20 fsr_version=4
FusionFix: GTAIV.EFLC.FusionFix.asi v5.1.2.0 loaded
render scale: Quality (1): 1707x960 -> 2560x1440
```

### `plugins\SISCO.prev.log` (or `SISCO.log`)

```
SISCO 1.0.8 ... GTA IV Complete Edition 1.2.0.59
card budget 15556 MB
budget 800 -> 4000 MB
car ... -> 200 MB, ped ... -> 180 MB
```

A later `brake` line is normal under load. A car budget below ~60 MB means the world is under pressure.

### `ScriptHookDotNet.log`

```
ScriptHookDotNet v1.7.1.8 BETA
DONE! 16 valid scripts found!
...successfully started script 'Gunplay'!
```

Access violations are logged but not fatal. See [09-known-issues.md](09-known-issues.md).

### `plugins\ProjectThunderCE.log`

```
Project Thunder CE 1.9 -- enabled=1 sound=1 explosions=1
audio ready: ... close, ... far thunder sound(s)
```

### `plugins\OnyxOak.ExtraNightShadows.log`

If present and it contains:

```
STARTUP_FAILURE ... fusionfix_integration_submit_relay_unrecognized
```

then Liberty's Shadows is not active. That is expected on this build.

---

## 3. Functional checklist

Do this once after a rebuild, in a **new game** or a safehouse save.

| # | Test | Pass condition |
|---|---|---|
| 1 | Main menu → new game | reaches gameplay, no freeze |
| 2 | Wait 60 s in traffic | no crash, textures resolve |
| 3 | Hold Tab | Liberty GTA V wheel opens; release equips |
| 4 | Tap Tab | holster / re-draw |
| 5 | F6 / R3 | Gunplay items wheel opens |
| 6 | Aim + Caps Lock | Focus slows time; vitals show |
| 7 | Hold Q in a car | Liberty Loadout radio wheel opens |
| 8 | Up arrow | iFruit opens; Maps sets a route |
| 9 | Drive a sedan | planted, no float; brakes build |
| 10 | Drive a sports car | rotates a little, then grips |
| 11 | Hit a curb / bump at speed | no launch, no instant spin |
| 12 | Handbrake turn | rear rotates, car catches |
| 13 | Night + rain | droplets, streetlights, no black sky |
| 14 | Ctrl+F7 → storm | bolt flashes, thunder is directional and not muffled |
| 15 | Buy a car at Grotti (**E**, **Shift+E**) | price shows, purchase completes, wanted star clears |
| 16 | Press **P**, then reload | personal vehicle blip; car returns at its saved spot |
| 17 | Ride an NRG900 | turns and leans; sport-bike engine note |
| 18 | Ride a PCJ | turns; classic street-bike note |
| 19 | Save and reload | scripts reload, no crash |
| 20 | Check `ScriptHookDotNet.log` | 16 scripts started (15 + PersonalVehicle) |
| 21 | Kill several peds, then hold Tab/LB | wheel appears immediately and stays |

---

## 4. Performance checks

| Area | Expected on the reference machine |
|---|---|
| 1440p FSR 4 Quality, city | ~90–110 fps (frame cap 97) |
| Night + rain | ~90 fps |
| Dense traffic | frame cap holds; SISCO may brake the budget |
| First 1–2 minutes | shader compilation stutter, then settles |

If fps is far below this, check in order:

1. `ScreenFilter` / `SunShaftsDecay` (Solitude)
2. `HighResolutionShadows` (try 0)
3. `ExtraDynamicShadows` (try 1)
4. Vehicle Density 44 → 30
5. `VanillaHighResRoads` removal

---

## 5. Crash triage

| Where | First suspect |
|---|---|
| Before menu | `d3d9.cfg`, DLSS-IV, DXVK |
| At world build, `+0x679651` | vehicle model archive / traffic data |
| ~15 s after world build, `+0x86F613` | animation group (`animgrp.dat`) |
| At load, `+0x9F969A` | a rewritten `hud.wtd` |
| Random `NetHook.Tick` | a `.cs` script calling a native |
| After 20+ min | address-space pressure; restart or lower density |

Collect:

```
plugins\SISCO.log
LibertyLoadout.log
ScriptHookDotNet.log
DLSS-IV.log
plugins\GTAIV_d3d9.log
plugins\ProjectThunderCE.log
plugins\OnyxOak.ExtraNightShadows.log
```

---

## 6. What "healthy" is not

- It is not zero log noise. OpenVR/OpenXR warnings, `outside=1` reloads and `missing=parachute` are normal.
- It is not a clean openrage verify on mod WTDs. openrage rejects valid mod RSC5 files.
- It is not Liberty's Shadows working. It currently does not.
- It is not ReShade being active. It currently is not.

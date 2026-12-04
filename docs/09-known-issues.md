# 09 — Known issues, crashes and dead ends

This page is the most valuable part of the repo: it records what **actually** fails on this build, with the evidence, so nobody has to rediscover it.

---

## 1. Car model packs crash at world build

**Symptom**

```
GTAIV.exe+0x679651   null model lookup
```

Crash during or about 30 s after the world build, on load or shortly after spawning traffic.

**Tested**

| Pack | Size | Result |
|---|---|---|
| GCU | 191.7 MB | crash |
| GTAMEN00 | 223.5 MB (121.8 MB curated) | crash |

**What was ruled out**

- Correct install path (`update\pc\models\cdimages\vehicles.img`) — still crashes.
- Booting with the pack's data but **without** its IMG — still crashes, so the trigger is in `vehicles.ide` / `cargrp.dat` / `popcycle.dat` / traffic references, not the IMG container.
- A texture-only pack at the same path loads fine.

**Cause**

Traffic/data references an add-on or missing model, and the vehicle budget cannot hold a 200 MB model archive. SISCO starts at 200 MB and brakes to **~40–112 MB** under address-space pressure.

**Fix**

- Stay on vanilla models.
- Use the texture-only `5a Vehicle Mods` pack.
- Never replace `vehicles.ide`, `cargrp.dat` or `popcycle.dat` with pack data.

---

## 2. Animated Weapons 3.0 crashes in the animation manager

**Symptom**

```
GTAIV.exe+0x86F613 / 0x86F5F9
read of 0xCDCDCDCD, null, or wild heap
~10–20 s after "world built", first mission / cutscene
stack through ProjectThunderCE.asi hook
```

**Cause**

`CAnimManager::GetAnimAssociation(groupId, hash)` gets an out-of-range animation-group id. Animated Weapons 3.0 replaces `animgrp.dat` (12,256 B) and inserts `gun@m4`, `gun@m40`, `gun@psg`, re-ordering the index-based group ids.

**Fix already applied**

- `update\0 Weapon Animations` → `_BUILD\disabled\aw3\`
- `WeaponAnimations.asi` → `.off`
- `animgrp.dat` restored from `_BUILD\backup-original-pack\pre-aw3\animgrp.dat` (12,357 B)

**Do not reinstall** Animated Weapons 3.0 or `WeaponAnimations.asi`.

---

## 3. texfury-corrupted WTDs

**Symptom**

Black screen or crash at load (`GTAIV.exe+0x9F969A`) after replacing `hud.wtd` with a texfury-merged file.

**Cause**

texfury's GTA IV RSC5 output is rejected by the game. It happened while merging 478's radar rings into Gunplay's `hud.wtd`.

**Fix**

- Revert to the mod's original `hud.wtd`.
- Do not use texfury on this game's WTDs.
- openrage can flag `corrupt deflate` on valid mod WTDs (HD weapons pack, GTAMEN) — that is a false positive, not proof of corruption.

---

## 4. Liberty's Shadows does not start

**Symptom** (`plugins\OnyxOak.ExtraNightShadows.log`)

```
STARTUP_FAILURE candidate=2.1.0
error=fusionfix_integration_submit_relay_unrecognized
normalized_game_rva=unavailable
startup_stage=shadow_backend_discovery
Liberty's Shadows could not connect to the required function or binding named above.
Game lighting is left unchanged.
```

**Cause**

Liberty's Shadows 2.1.0 cannot find the FusionFix shadow relay in FusionFix 5.1.2. It is a compatibility failure, not a user error.

**Fix**

- Remove `plugins\OnyxOak.ExtraNightShadows.asi` (and its shader files) until a build supports 5.1.2.
- Do not enable "Extra Night Shadows" expecting the mod to work; FusionFix's own lamppost/headlight shadows still work.

---

## 5. Liberty Loadout settings menu refuses to open

**Symptom**

```
[settings-menu] cannot open blocked=none
[crash] code=0xC0000005 address=... module=...+0x2E60
```

The menu key reaches the mod, but the gate says "blocked=none" and refuses. The crash offset varies (`0x2E60`, `0x3800`, `0x49A0`, `0x4EF8`).

**Cause**

A bug in Liberty Loadout 0.21.0 on this install. It happens in a clean session, so it is not a conflicting key.

**Workaround**

- Do not rely on the in-game menu.
- Edit `plugins\LibertyLoadout.ini` and `plugins\LibertyLoadout\themes\*.ini` directly.
- `WatchSettingsFiles TRUE` applies edits live.
- The wheel/radio still work; only the settings menu is dead.

---

## 6. Weapon wheel ownership (resolved 2026-12-04)

**Symptom (historical)**

Editing `Liberty.ini` (ring radius, colours, icons) did not change the weapon wheel.

**Cause**

Until 2026-12-04 Liberty's weapon wheel was off (`EnableWeaponWheel FALSE`) and Gunplay owned Tab/LB. Liberty's theme only affected the radio wheel.

**Fix applied**

- Liberty Loadout: `EnableWeaponWheel TRUE`, `Theme Modern`, `WeaponIcons Color`; it now owns **Tab/LB** with the GTA V layout.
- Gunplay: `WheelKey = 117` (F6), `PadWheel = 0x0080` (R3); it keeps the items wheel (armour, med kits, hat/glasses, flashlight, quick slots).
- `Modern.ini` carries the bold values (240 radius, 0.80 opacity, 40 px, blue accent).
- Backup: `_BUILD\backup-wheel-gtav-20261204-103231`.

**Revert**

`EnableWeaponWheel FALSE`, `Theme Liberty`, `Gunplay WheelKey = 9`, `PadWheel = 0x0100`.

---

## 7. VI HUD scripts are disabled

**Symptom**

`VIMinimap.asi` loads, but the VI HUD money/stars/fuel/bank rows are missing.

**Cause**

The C# scripts are renamed `.off`:

```
VIHud.cs.off, VIMinimap.cs.off, VIBank.cs.off, VIExtras.cs.off,
VIFuel.cs.off, VIOptions.cs.off, VIPolice.cs.off, VIRadio.cs.off, VISkills.cs.off
```

`VIHud.ini` still says `Enabled=1`, which is misleading; the script is not loaded.

**Fix**

If you want the full HUD, rename them back one at a time and watch `ScriptHookDotNet.log`. Keep `VIMinimap.asi`.

---

## 8. ReShade and RealityFX are installed but not rendering

**Evidence**

- `GTAIV_d3d9.log` has no ReShade lines.
- `ReShade.log` is 0 bytes.
- `RealityFX.addon32.off` is renamed off.
- `RealityIV_Loader.ini` has `DisableGraphicsHook=1`.

**Consequence**

`TrueEnhanced-Vibrant.ini` / `GTAIV-Clean.ini` are dormant. The image is DXVK + DLSS-IV + Solitude, not ReShade.

**If you want ReShade**

Install it as a Vulkan layer deliberately (`ReShade32.json` is a `VK_LAYER_reshade` manifest) or use a proxy DLL. Do not add a second `d3d9.dll`.

---

## 9. ScriptHookDotNet access violations

**Symptom**

```
Error during NetHook.Tick:
System.AccessViolationException: Attempted to read or write protected memory.
```

Repeated at 21:29:43, 21:35:21, 21:35:57, 21:38:05 in the reference session. The game continued.

**Cause**

A script calling a native with invalid arguments or after a resource was torn down. The stack does not name the script.

**Isolation order**

1. Keep `Gunplay`, `iFruitOS`, `SpeedoMeter`, `WeaponRecoil`.
2. Add `DynamicScenarios`, `StopRightThere`, `ChopShop`, `GreetTauntRob`, `LootDrop`.
3. Add `WardrobeVanScript`, `VRegen`, `FistfightRandomizer`, `Euphoria`, `Fighting`.

If it becomes a hard crash, remove `DynamicScenarios` first (it touches many world objects per tick).

---

## 10. Solitude config drift

The build notes and the live configs disagree. See [03-graphics.md](03-graphics.md) for the table. The two that change the image most:

- `ScreenFilter`: notes say `5` (Solitude), live file says `1`.
- `SunShaftsDecay`: notes say `0.86`, live file says `0.95`.

Set them to `5` and `0.86` if the sky looks washed out or the sun shafts are too long.

---

## 11. Endgame helicopter missions

The two late helicopter missions are sensitive to high frame rates. FusionFix's frame limiter is 97 fps. Set `FpsLimit = 60` before those missions and restore 97 afterwards.

This is a vanilla CE issue, not a mod conflict.

---

## 12. 32-bit address space

GTA IV CE is a 32-bit LAA executable with a **4 GB** address space. Everything else follows:

- SISCO can only raise the budget inside that 4 GB.
- The card's 16 GB is irrelevant to the game's own allocation.
- A 200 MB vehicle model archive plus the texture pack is over the practical limit.
- Long sessions fragment the space; SISCO brakes the budget down to protect against a crash.
- A restart clears the fragmentation.

If the game starts dropping textures after 20–30 minutes, restart it. That is normal for this engine at this mod load.

---

## 13. Harmless log noise

- `OpenVR: could not open registry key` / `OpenXR` warnings in `GTAIV_d3d9.log` — DXVK probing VR runtimes. Ignore.
- `[settings-reload] ... outside=1` — Liberty Loadout noticing a changed file outside the game. Harmless.
- `[weapon-icons] ... missing=parachute` — the CE pack has no parachute icon in the base game. Harmless.
- `[radio-capture] first attempt returned without crashing` — normal.
- `0 openrage errors` is not required for a mod WTD; the game's loader is more permissive than openrage.

## 14. Bikes were stock in V8

V8 deliberately skipped bikes and restored their stock rows. Stock IV bikes are over-damped, have a late peak slip angle (14–18°) and a stiff front end, which reads as "hard to turn, then skids". V9 gives them their own model and lean data. If a bike still feels wrong, the cause is now the V9 bike profile, not a missing tune — see [14-bikes.md](14-bikes.md).

## 15. Personal vehicle mods

The installed pair is **IV Car Dealers 1.1.0** + **IV.EFLC_PersonalVehicle 1.1.0.3**.

- Do **not** run a second ownership system (Scottyus1, GTAMEN00, LCVS, LastCar) at the same time. Two systems fight over blips, dealership areas and the personal-vehicle slot.
- **E / Shift + E** are dealership keys. Proper Cover uses **E** only while aiming; the dealership check runs inside a showroom area, so they do not overlap in normal play.
- **P** is the personal-vehicle key. No other active mod uses it.
- Buying a car briefly gives a wanted star; the dealer script clears it. Stay in the showroom until you enter the car.
- If a purchased car disappears, check `ScriptHookDotNet.log` for `IV.EFLC_PersonalVehicle` and confirm the `.net.dll` is in `scripts\`.
- The personal vehicle is still subject to handling V9 and the 4 GB streaming budget.

## 16. Bike sounds are an RPF edit

The NRG and PCJ engine banks are replaced inside `update\pc\audio\sfx\streamed_vehicles.rpf`. If a bike is silent or the game crashes at audio init:

1. Restore `_BUILD\backup-bikesounds-20261204-073947\streamed_vehicles.rpf`.
2. Confirm the entry names are lowercase and extensionless (`1000_racebike`, `600_streetbike`).
3. Re-inject with `openrage put`; do not use SparkIV or texfury on this RPF.

The TLAD/TBoGT bikes were not changed and keep their stock audio.

---

## 17. Weapon wheel disappears during combat — fixed

**Symptom**

Holding Tab/LB during or just after a fight sometimes drew no wheel for a few seconds, then it came back.

**Cause**

Gunplay's `Frame()` calls `ScanPeds(me)` before `DrawWheel(...)`. `ScanPeds` called `World.GetPeds(mp, 60f)`, which internally reads `Ped.Position`. If a ped is deleted during that call, SHVDN throws `NonExistingObjectException` and the whole `Frame()` aborts — including the wheel draw. `Gunplay.log` showed bursts of:

```
ERR at 'scan' GTA.NonExistingObjectException
  at GTA.Ped.get_Position()
  at GTA.World.GetPeds(...)
  at Gunplay.ScanPeds(Ped me)
  at Gunplay.Frame()
```

An 8-second burst is enough for the wheel to appear "gone for a bit".

**Fix**

`scripts\Gunplay.cs`, `ScanPeds`:

- `World.GetPeds` is wrapped in `try/catch`; a failed scan returns and the frame continues.
- Each ped body is wrapped in `try/catch`; a ped that dies mid-scan is skipped.

Backup: `_BUILD\backup-gunplay-wheel-20261204-102812\Gunplay.cs`.

This is the weapon wheel only. Liberty Loadout's separate `0xC0000005` at `0x0153A89C` is the radio path and is unchanged.

## 18. IV Car Dealers crashes (disabled)

**Symptom**

`GTAIV.exe` dies with `0xC0000005` in `IVCarDealers.asi`:

```
Faulting module name: IVCarDealers.asi, version: 0.0.0.0
Exception code: 0xc0000005
Fault offset: 0x000021c3
```

Windows Application Error recorded it at **13:09, 13:54 and 14:18** on 2026-12-04.

**Cause**

The dealership ASI, not the personal-vehicle script and not the 4 GB streaming limit. `IVCarDealers.asi` is v1.1.0 and faulted at the same offset every time.

**Fix applied**

- `IVCarDealers.asi` → **`IVCarDealers.asi.off`**
- `car_dealers\dealers.conf` → `show_icons = false`
- `IV.EFLC_PersonalVehicle.net.dll` stays active, so **P** still marks/restores a personal car.

**If you want buying back**

Use one of these instead of re-enabling IV Car Dealers:

- **Scottyus1 Liberty City Dealerships & Garages 1.6** — <https://www.nexusmods.com/gta4/mods/1431>
- **GTAMEN00 Ultimate Vehicle Script 1.5** — <https://www.gtainside.com/gta4/mods/script-mods-e-g-lua-and-asi/223377-gtamen00-ultimate-vehicle-script> (enable Dealers + Registration/Garages only)
- **Dealerships - Purchase a Personal Vehicle** — <https://www.nexusmods.com/gta4/mods/1573>

Backup: `_BUILD\backup-ivcardealers-crash-20261204-143308`.

## Rollback order

If the game stops booting, remove one thing at a time in this order:

1. Optional visuals: `OnyxOak.ExtraNightShadows.asi`, `ProjectThunderCE.asi`, `VolumetricLights.asi`.
2. Scripts: `DynamicScenarios.cs`, `StopRightThere.cs`, `GreetTauntRob.cs`.
3. UI: `Gunplay.cs`, `iFruitOS.cs`, `LibertyLoadout.asi`.
4. Streaming: `SISCO.asi` (game will boot with vanilla limits).
5. Upscaling: restore the original `DLSS-IV.cfg`, delete `d3d9.cfg`.

Keep `FusionFix` and the base archive until last; they are the foundation.

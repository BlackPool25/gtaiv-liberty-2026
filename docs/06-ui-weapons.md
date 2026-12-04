# 06 — UI, weapons and HUD

## The important wiring fact

Two wheel systems, now split deliberately:

| Mod | Key | Role |
|---|---|---|
| **Liberty Loadout 0.21** | **Tab / LB** | **weapon wheel — GTA V `Modern` theme, `Color` icons** |
| **Liberty Loadout 0.21** | Tab in a car | radio wheel |
| **Gunplay 1.4** | **F6 / R3** | items wheel (armour, med kits, hat/glasses, flashlight, quick slots); reticles/Focus unchanged |

**History:** until 2026-12-04 Gunplay owned Tab/LB and Liberty's weapon wheel was disabled (`EnableWeaponWheel FALSE`). That is why editing `Liberty.ini` did not change the wheel — Liberty was not drawing it. The wheel was switched on 2026-12-04: `EnableWeaponWheel TRUE`, `Theme Modern`, `WeaponIcons Color`; Gunplay moved to F6/R3 so its ITEMS tab is still available.

Controls:

- **Tab / LB** — Liberty weapon wheel (hold, aim, release)
- **F6 / R3** — Gunplay items wheel (armour, med kits, hat/glasses, flashlight, weapon fallback)
- **Q** — switch tabs inside Gunplay's F6 wheel

---

## Gunplay 1.4

Source: <https://www.nexusmods.com/gta4/mods/1790>

Live `scripts\Gunplay.ini`:

| Setting | Value | Meaning |
|---|---|---|
| `Camera` | 0 | game's aim camera (not the closer over-shoulder one) |
| `Reticle` | 1 | GTA 6-style reticles |
| `IdleDot` | 1 | dot while a gun is out |
| `HitMarkers` | 1 | hit/put-down/kill ticks |
| `ShotKick` | 0 | no camera kick per shot |
| `KillCam` | 1 | slow-motion fight-ending kill |
| `Focus` | 1 | slow-motion ability |
| `Vitals` | 1 | lethal/disabling spots in Focus |
| `VitalShots` | 1 | head/heart kill, arm disarm, leg drop |
| `Bars` | 1 | health + Focus bars |
| `Wheel` | 1 | items wheel on F6/R3 |
| `Items` | 1 | ITEMS tab + quick slots |
| `ShoulderMirror` | 1 | real mirrored shoulder switch with `GunplayMirror.asi` |
| `LockOn` | 0 | free aim (shots go to the reticle) |
| `FocusKey` | 20 | Caps Lock |
| `FocusSpeed` | 0.35 | game speed in Focus |
| `FocusSeconds` | 6 | full bar duration |
| `WheelKey` | 117 | F6 |
| `PadWheel` | 0x0080 | R3 (right-stick click) |
| `TabKey` | 81 | Q (weapons ↔ items inside the wheel) |
| `WheelSpeed` | 0.12 | game speed while wheel open |
| `WheelHold` | 0.25 | hold time before it opens |
| `ItemMax` | 2 | med kits / armour carried |
| `TorchRange` / `TorchPower` | 10 / 10 | flashlight |
| `AimDolly` / `RifleDolly` / `FocusDolly` | -0.75 / -0.30 / -0.21 | aim camera offsets |
| `AimFov` / `FocusFov` | 1.0 / 0.92 | aim zoom |
| `KillCamChance` | 0.15 | mid-fight chance |
| `ReticleScale` | 1.0 | reticle size |

`GunplayMirror.asi` sits in the game root, not `plugins\`.

### Local wheel patch (2026-12-04)

`Gunplay.cs` was patched at `ScanPeds`: `World.GetPeds` and each ped body are now wrapped in `try/catch`. Before, a ped dying during the scan threw `NonExistingObjectException` and aborted the whole frame **before** `DrawWheel`, so the weapon wheel vanished for the duration of a fight. The scan now skips that tick or that ped and the frame continues to draw.

Backup: `_BUILD\backup-gunplay-wheel-20261204-102812\Gunplay.cs`.
No INI change; the script recompiles at game start.

---

## Liberty Loadout 0.21.0

Source: <https://www.nexusmods.com/gta4/mods/1226>

Live `plugins\LibertyLoadout.ini`:

| Key | Value |
|---|---|
| `Theme` | `Modern` |
| `EnableWeaponWheel` | **TRUE** |
| `EnableRadioWheel` | **TRUE** |
| `KeyboardWheelKey` / `RadioWheelKey` | `9` (Tab) |
| `WeaponWheelControllerButton` | `LB` |
| `SettingsMenuKey` | `119` (F8) |
| `WatchSettingsFiles` | `TRUE` |

### Theme values (`plugins\LibertyLoadout\themes\Modern.ini`)

The GTA V layout (`Modern`) carries the bold restyle:

| Key | Value |
|---|---|
| `WheelOuterRadius` | 240 |
| `WheelInnerRadius` | 104 |
| `WheelSegmentGap` | 1.60 |
| `WedgeRed/Green/Blue` | 70 / 78 / 92 |
| `WedgeOpacity` | 0.80 |
| `WedgeOutlineWidth` | 4 |
| `WedgeOutlineUsesAccent` | TRUE |
| `WedgeOutlineOuterAlpha` | 220 |
| `HighlightOpacityInner` | 1.00 |
| `RimAlpha` | 0 |
| `OuterTrackWidth` | 0 |
| `WeaponIconSize` | 40 |
| `WeaponIcons` | **Color** |
| `CustomWeaponIconsFallback` | Color |
| `CenterTextScale` | 1.60 |
| `TintAlpha` | 190 |
| `WedgeCornerRadius` | 10 |
| `WeaponAccentRed/Green/Blue` | 80 / 160 / 255 |

`Liberty.ini` is kept as the classic-layout restyle/backup.

These affect the **weapon wheel** and the **radio wheel**. The blue accent keys (`WedgeOutlineUsesAccent`, `WeaponAccent*`) have not appeared in the `[settings-reload]` applied list on 0.21, so the outline may stay grey even with them set.

### Known menu bug

`SettingsMenuKey` is F8, but pressing it gives:

```
[settings-menu] cannot open blocked=none
[crash] 0xC0000005 ... module=...+0x2E60
```

The menu refuses to open even in a clean session and logs a crash inside the mod. This is a 0.21.0 bug on this install. Every setting is a text key and the file watcher applies edits live, so the menu is not required.

---

## iFruit Phone 1.2.3

Source: <https://www.nexusmods.com/gta4/mods/1782>

Files:

```
iFruitRT.asi
scripts\iFruitOS.cs
scripts\iFruitGal.bin
scripts\iFruitStock\
update\ModernPhone\IV\ModernPhone.img
update\pc\textures\ifruit_*.wtd
rtx_comp\   (only for RTX Remix)
```

Controls:

- **Up arrow / D-pad up** — phone out
- arrows / D-pad — navigate
- **Enter / A** — open
- **Backspace / B** — back
- **F2** — record a clip for the Editor
- Maps: hold arrows / right stick to move, **Q/E or LB/RB** zoom, Enter pin, type/Y search, X ends route
- Camera: mouse/right stick aim, Up/Down zoom, Left/Right selfie, Enter shoot
- Photos saved to `%GAME%\iFruit Photos\`

The Bank app needs VI HUD 1.0+; with the VI HUD scripts disabled, the bank shows "not available" (expected).

---

## VI HUD 1.0.3 — installed, scripts off

Source: <https://www.nexusmods.com/gta4/mods/1798>

Present:

```
VIMinimap.asi
VIMinimap\
update\pc\textures\vihud.wtd
update\pc\textures\viextras.wtd
```

Disabled by renaming to `.off`:

```
scripts\VIHud.cs.off
scripts\VIMinimap.cs.off
scripts\VIBank.cs.off
scripts\VIExtras.cs.off
scripts\VIFuel.cs.off
scripts\VIOptions.cs.off
scripts\VIPolice.cs.off
scripts\VIRadio.cs.off
scripts\VISkills.cs.off
```

`VIMinimap.asi` still loads. If you want the full VI HUD, rename the scripts back **one at a time** and watch `ScriptHookDotNet.log`; the script layer is the part that was unstable, not the minimap plugin.

The VI HUD config files are kept in `configs/scripts/` for reference.

---

## HD weapons

**Complete Edition HD Weapons Pack 1.0.0** — <https://www.nexusmods.com/gta4/mods/967>

```
update\pc\models\cdimages\weapons.img
update\pc\textures\hud.wtd
update\TLAD\pc\textures\hud.wtd
update\TBoGT\pc\textures\hud.wtd
```

It replaces the grey weapon/fist icons with colour HD art and updates the HUD weapon icons.

**Conflict:** delete or rename

```
update\4 Higher Resolution Misc Pack\weapons_HQspec -deleteifyouhaveweaponmods.img
```

if it is present. The file name is the pack author's instruction.

> openrage reports 15 WTDs in the HD pack as `corrupt deflate`. This is a false positive: the archive has the full 159 resources and the game reads the textures. Do not "repair" it with texfury.

---

## Plates, speedometer, FPS

| Item | Files | Notes |
|---|---|---|
| Liberty City Plates | `plugins\LibertyCityPlates.asi`, `.txt`, `update\5b ...\*.img` | city-specific plates |
| Speedometer | `scripts\SpeedoMeter.net.dll`, `.ini`, `textures\speedometer\` | HUD speedo |
| FPS counter | `scripts\FpsCounter.cs` | top-left, scale 0.26 |
| Weapon Recoil | `scripts\WeaponRecoil.net.dll`, `.ini` | recoil/accuracy |

`WeaponRecoil.ini` live highlights: universal multiplier 0.75, recoil amount 0.85, shotgun multiplier 9, camera shake 0.5, vehicle shake 0.08, burst pitch ceiling 10, burst reset 350 ms, drive-by accuracy 1.2.

---

## Keybinds summary

| Key | Action |
|---|---|
| **Tab** (hold) | Liberty weapon wheel (GTA V `Modern`); tap holster |
| **F6 / R3** | Gunplay items wheel |
| **Q** (Gunplay wheel open) | ITEMS tab |
| **Caps Lock** | Focus |
| **E** (aiming) | shoulder swap (Proper Cover) |
| **Up arrow** | iFruit |
| **P** | mark/unmark personal vehicle |
| **E / Shift+E** | dealership buy/sell (inside a showroom) |
| **F2** | iFruit video record |
| **Ctrl+F7** | Project Thunder menu |
| **F4** | IV-SDK console |
| **Ctrl+F11** | reload IV-SDK scripts |
| **F8** | Liberty Loadout settings menu (currently broken) |

# 12 — How everything is wired

This page is the dependency and conflict map. If you are debugging, start here.

## Boot chain

```mermaid
flowchart TD
    EXE[GTAIV.exe 1.2.0.59] --> ASI[dinput8.dll<br/>Ultimate ASI Loader]
    EXE --> D3D[d3d9.dll<br/>DXVK 3.1.1 front-end]
    D3D --> VK[vulkan.dll<br/>DXVK 3.1.1 backend]
    VK --> DLSS[DLSS-IV.asi<br/>FSR 4 upscale]
    ASI --> FF[FusionFix.asi]
    ASI --> SISCO[SISCO.asi]
    ASI --> PLUG[plugins: LibertyLoadout,<br/>ProjectThunderCE, VolumetricLights,<br/>IVLodLights, RainDroplets,<br/>OnyxOak, VehicleCam,<br/>ProperCover, Plates,<br/>IVCarDealers]
    ASI --> IVSDK[IVSDKDotNet.asi]
    ASI --> SHVDN[ScriptHookDotNet.asi]
    FF --> UPD[update/ overlay]
    IVSDK --> IVS[MoveImprove,<br/>ModernDynamicCamera]
    SHVDN --> CS[scripts: Gunplay, iFruit,<br/>DynamicScenarios, ChopShop,<br/>StopRightThere, GreetTauntRob,<br/>LootDrop, VRegen, Wardrobe,<br/>SpeedoMeter, WeaponRecoil, FPS,<br/>PersonalVehicle]
    CS --> UPD
    PLUG --> UPD
```

## Layer responsibilities

| Layer | Members | Owns |
|---|---|---|
| **Loader** | `dinput8.dll` | loading `.asi` from root and `plugins\` |
| **Graphics hook** | `d3d9.dll`, `vulkan.dll`, `DLSS-IV.asi` | D3D9→Vulkan, FSR 4, HDR |
| **Core hook** | `GTAIV.EFLC.FusionFix.asi` | CE fixes, `update/` overlay, frame cap, shadows, post FX |
| **Memory** | `SISCO.asi` | streaming budget, audio slots, address-space brake |
| **Script hosts** | `ScriptHook.dll`, `ScriptHookDotNet.asi`, `IVSDKDotNet.asi` | `.cs` and `.ivsdk.dll` execution |
| **Plugins** | Liberty Loadout, Thunder, Volumetric, IVLod, Rain, Onyx, VehicleCam, ProperCover, Plates, LocalDent | their own hooks/render passes |
| **Scripts** | Gunplay, iFruit, DynamicScenarios, ChopShop, StopRightThere, GreetTauntRob, LootDrop, VRegen, Wardrobe, SpeedoMeter, WeaponRecoil, FPS, Euphoria, Fighting, Fistfight, PersonalVehicle | gameplay, UI, audio triggers, vehicle ownership |
| **Data** | `update\common\data`, `update\pc`, episode folders | handling, timecyc, vehicles, textures, audio |
| **Content packs** | `update\0 ... 10`, `Various Fixes`, `VanillaHighResRoads` | world textures, maps, characters |

## Initialization order (from the logs)

1. `d3d9.dll` → DXVK 3.1.1 reads `dxvk.conf`.
2. `DLSS-IV.asi` reads `plugins\DLSS-IV.cfg`; loads `DLSSIV\`; hooks `CreateDevice`.
3. `FusionFix.asi` loads; `SISCO.asi` hooks `CreateDevice` after it and chains.
4. `LibertyLoadout`, `ProjectThunderCE`, `VolumetricLights`, `IVLodLights`, `RainDroplets`, `OnyxOak`, `VehicleCam`, `ProperCover` install their hooks.
5. `ScriptHookDotNet` starts 15 `.cs` scripts.
6. `IV-SDK` starts `MoveImprove` and (if enabled) `ModernDynamicCamera`.
7. `update/` data is mounted; `handling.dat` is read at vehicle init.

This order is why **FusionFix must be installed before SISCO and DLSS-IV**, and why `ScriptHookDotNet` must be present before any `.cs` mod.

## Dependency requirements

| Mod | Requires |
|---|---|
| FusionFix | Ultimate ASI Loader |
| DLSS-IV | FusionFix + Vulkan API + DXVK |
| SISCO | FusionFix (recommended) + DXVK for the budget |
| Solitude 3 | FusionFix 4.0.5+ (5.1.2 here) |
| VolumetricLights | FusionFix |
| Liberty's Shadows | FusionFix; **currently incompatible with 5.1.2** |
| Gunplay | ScriptHookDotNet + FusionFix |
| iFruit | ScriptHookDotNet + FusionFix |
| VI HUD | ScriptHookDotNet + FusionFix |
| Liberty Loadout | ASI loader |
| Project Thunder CE | ASI loader (no IV-SDK) |
| MoveImprove / ModernDynamicCamera | IV-SDK .NET |
| DynamicScenarios / StopRightThere / GreetTauntRob / ChopShop | ScriptHookDotNet |
| LocalDentIV | ASI loader + stock vehicle models |
| IV Car Dealers | **disabled** — crashed at `+0x21C3`; ASI renamed `.off` |
| IV.EFLC_PersonalVehicle | ScriptHookDotNet 1.7.x |
| Proper Cover / VehicleCam | ASI loader + FusionFix |

## File conflicts

| File | Competing owners | Resolution in this build |
|---|---|---|
| `update\pc\textures\hud.wtd` | Gunplay, HD Weapons, VI HUD | HD Weapons last; Gunplay draws its own reticles; VI HUD scripts off |
| `update\pc\models\cdimages\weapons.img` | HD Weapons Pack, `4 Higher Resolution Misc Pack\weapons_HQspec` | HD Weapons; delete `weapons_HQspec ...img` |
| `update\common\data\animgrp.dat` | Animated Weapons 3.0 vs stock | stock restored; AW3 disabled |
| `update\common\data\timecyc.dat` | Solitude 3 vs DayL | Solitude owns it; DayL parked |
| `update\common\data\handling.dat` | Handling V9 vs Custom Handling V3 | V9 (generated from stock) |
| `update\pc\models\cdimages\vehicles.img` | GCU / GTAMEN vs stock | **stock; no model archive** |
| `update\common\data\frontend_pc.dat` | Expanded Menu Map vs FusionFix menu | Expanded Menu Map, labels match FusionFix 5.1.2 |
| `update\*\pc\textures\radio_hud_*.wtd` | Colored Radio vs vanilla | Colored Radio |
| `update\pc\audio\sfx\streamed_vehicles.rpf` | stock vs NRG/PCJ sound mods | NRG/PCJ banks replaced; backup kept |
| `d3d9.dll` / `vulkan.dll` | DXVK vs ReShade vs DLSS-IV | one DXVK; ReShade not injected |
| `ScriptHookDotNet.asi` | one copy only | one, in root |
| `IVSDKDotNet.asi` | one copy only | one, in root |
| personal vehicle slot | IV.EFLC_PersonalVehicle vs any other ownership mod | only one ownership system installed |

## Ownership of controls

Two mods can bind the same key. The active owner:

| Input | Owner | Evidence |
|---|---|---|
| Tab / LB (weapon wheel) | Liberty Loadout | `EnableWeaponWheel TRUE`, `Theme Modern`; Gunplay `WheelKey` moved to F6 |
| Tab / LB (radio wheel) | Liberty Loadout | `EnableRadioWheel TRUE` |
| F6 / R3 (items wheel) | Gunplay | `WheelKey = 117`, `PadWheel = 0x0080` |
| Caps Lock | Gunplay Focus | `FocusKey = 20` |
| Q in a car | Liberty Loadout radio wheel / Gunplay items | context-dependent |
| E while aiming | Proper Cover shoulder swap | `ProperCoverandDrive-By.ini` |
| E / Shift+E in a showroom | **disabled** (IV Car Dealers `.off`) | crash at `+0x21C3` |
| P | PersonalVehicle | `IV.EFLC_PersonalVehicle.ini` |
| Up arrow | iFruit | `iFruitOS.cs` |
| Ctrl+F7 | Project Thunder | mod menu |
| F4 / Ctrl+F11 | IV-SDK console / reload | `IVSDKDotNet\config.ini` |
| F8 | Liberty Loadout menu | broken in 0.21 |

## Memory chain

```mermaid
flowchart LR
    GPU[RX 7900 GRE 16 GB] --> DXVK[DXVK sees card]
    DXVK --> SISCO[SISCO budget<br/>4000 MB start]
    SISCO --> BRAKE[address-space brake<br/>4000 → 800 MB]
    BRAKE --> CAR[car budget<br/>200 → 40 MB]
    CAR --> CRASH[200 MB model packs<br/>do not fit]
```

This is the single chain that explains the vehicle-pack failure, the late-session texture loss, and why `VehicleBudget` must stay 0.

## Where to look when something breaks

| Symptom | First file |
|---|---|
| No image / black screen | `GTAIV_d3d9.log`, `DLSS-IV.log`, `d3d9.cfg` |
| Missing textures / late LODs | `plugins\SISCO.log` |
| Script missing | `ScriptHookDotNet.log` |
| IV-SDK script missing | `IVSDK\` config, `IVSDKDotNet` folder |
| Wheel/theme wrong | `Gunplay.ini` vs `LibertyLoadout.ini` (ownership table above) |
| Thunder wrong | `plugins\ProjectThunderCE.log`, `.ini` |
| Crash at load | `CrashDumps\`, Event Viewer, [09-known-issues.md](09-known-issues.md) |

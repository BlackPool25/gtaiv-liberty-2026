# 01 — Install order

Install in this order. Later layers assume the earlier ones are in place. Do not skip Phase 8 (configs) — several mods are configured away from their defaults.

Throughout, `%GAME%` = the folder containing `GTAIV.exe` (reference: `D:\Games\GTAIV-1.2.0.59`).

---

## Phase 0 — Clean game

1. Install GTA IV: The Complete Edition **1.2.0.59** from Steam.
2. Launch once, set language/resolution, quit.
3. Back up the clean folder.
4. Verify `GTAIV.exe` is 28,225,536 bytes / FileVersion `1.2.0.59`.

Do not install a downgrade or a third-party repack over this. The build is CE-specific.

---

## Phase 1 — Liberty Drag-and-Drop (base archive)

Install **Liberty Drag-and-Drop — Faithful Complete Edition**, hotfix **23.11.2026**.

Source: <https://gillian-guide.github.io/drag-and-drop-archive/>

The archive is a drop-in pack. It supplies the large `update/` content:

- `0 Minor Mods`, `0 Relaxed Friendships IV`
- `1 Potential Grim`
- `1. VolumetricLights`
- `2a Props Restoration`, `2b Restored Vegetation`, `2c Restored Graffiti`
- `3a Various Pedestrian Actions`, `3b Restored Pedestrians`
- `4 Higher Resolution Misc Pack`
- `5a Vehicle Mods`, `5b GTAIV.EFLC.CityPlates`
- `6 Characters Fixes`, `6a Character Texture Overhaul`, `6b Remastered Protagonists`
- `7 Console Visuals`, `8 Better Vegetation`, `9 Project Glass`, `10 More Visible Interiors`
- `Various Fixes`, `VanillaHighResRoads`, `GTAIV.EFLC.FusionFix`
- Animation, pedestrian, audio and map fixes

It also supplies the base UI/visual choices (Solitude timecycle, VolumetricLights, etc.).

**After this phase:** the game should already boot. Test it before adding the overlay.

> If the archive ships a different FusionFix version, continue to Phase 2 anyway — the overlay updates it.

---

## Phase 2 — Foundation and streaming

### 2.1 FusionFix 5.1.2

Source: <https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix>

Copy over the archive's copy:

| File | Destination |
|---|---|
| `GTAIV.EFLC.FusionFix.asi` | `%GAME%\plugins\` |
| `GTAIV.EFLC.FusionFix.ini` | `%GAME%\plugins\` |
| `GTAIV.EFLC.FusionFix.cfg` | `%GAME%\plugins\` (generated; can be replaced by `configs/`) |
| `GTAIV.EFLC.FusionFix\*.img` | `%GAME%\update\GTAIV.EFLC.FusionFix\` |
| shaders | `%GAME%\update\common\shaders\` (as shipped) |

### 2.2 Ultimate ASI Loader

Usually bundled with FusionFix as `dinput8.dll`. Keep **one** loader. Reference size: 8,834,752 bytes.

### 2.3 DLSS-IV 1.1.1

Source: <https://www.nexusmods.com/gta4/mods/1430>

| File / folder | Destination |
|---|---|
| `DLSS-IV.asi` | `%GAME%\plugins\` |
| `DLSS-IV.cfg` | `%GAME%\plugins\` |
| `vulkan.dll` | `%GAME%\` |
| `DLSSIV\` | `%GAME%\` |

DLSS-IV ships **DXVK 3.1.1** as `vulkan.dll`. It replaces the copy FusionFix installed. Keep exactly one.

`d3d9.dll` (DXVK 3.1.1 front-end, ~1.3 MB) and `d3d9.cfg` (`API=1` = Vulkan) live in `%GAME%\`.

### 2.4 SISCO 1.0.8

Source: <https://www.nexusmods.com/gta4/mods/1453>

| File | Destination |
|---|---|
| `SISCO.asi` | `%GAME%\plugins\` |

No INI. SISCO logs to `plugins\SISCO.log` / `SISCO.prev.log`.

**Critical:** FusionFix `VehicleBudget = 0` and `PedBudget = 0`. SISCO owns the budget.

---

## Phase 3 — Visual stack

### 3.1 Solitude 3

Source: <https://www.nexusmods.com/gta4/mods/417>

Overwrites timecycle data. Do **not** mix with another timecycle mod.

| File | Destination |
|---|---|
| `timecyc.dat`, `timecycext.dat`, `timecyclemodifiers*.dat`, `visualSettings.dat` | `%GAME%\update\common\data\` and the TLAD/TBoGT equivalents |
| `coronas.wtd`, `stipple.wtd` | `%GAME%\update\pc\textures\` |
| `frontend_menus.xml` | `%GAME%\update\common\data\` |

After install, set FusionFix as described in [03-graphics.md](03-graphics.md):
`ScreenFilter = 5`, `SunShaftsDensity = 0.9`, `SunShaftsDecay = 0.86`.

### 3.2 VolumetricLights 2.00

Usually bundled with Solitude 3.

| File / folder | Destination |
|---|---|
| `VolumetricLights.asi` | `%GAME%\plugins\` |
| `VolumetricLights.ini` | `%GAME%\plugins\` |
| `update\1. VolumetricLights\VolumetricLights.img` | `%GAME%\update\1. VolumetricLights\` |
| Volumetric shaders | `%GAME%\update\common\shaders\` |

### 3.3 IVLodLights

| File | Destination |
|---|---|
| `IVLodLights.asi` | `%GAME%\plugins\` |
| `IVLodLights.cfg` | `%GAME%\plugins\` |
| `IVLodLights.dat` | `%GAME%\plugins\` |

### 3.4 Fusion Rain Droplets

| File | Destination |
|---|---|
| `GTAIV.FusionRainDroplets.asi` | `%GAME%\plugins\` |
| `GTAIV.FusionRainDroplets.cfg` | `%GAME%\plugins\` |
| `fx_rain.wtd`, rain shader | `%GAME%\update\pc\textures\`, `update\common\shaders\` |

### 3.5 Liberty's Shadows 2.1 — optional, currently fails

Source: <https://www.nexusmods.com/gta4/mods/1459>

Install files, but be aware it **does not start** with the current FusionFix build (see [09-known-issues.md](09-known-issues.md)). It leaves lighting unchanged and logs a startup failure. Either skip it or remove `OnyxOak.ExtraNightShadows.asi` until a compatible build appears.

---

## Phase 4 — UI and weapons

Order matters here because of `hud.wtd` / weapon-icon conflicts.

### 4.1 Gunplay 1.4

Source: <https://www.nexusmods.com/gta4/mods/1790>

| File / folder | Destination |
|---|---|
| `Gunplay.cs` | `%GAME%\scripts\` |
| `Gunplay.ini` | `%GAME%\scripts\` |
| `GunplayMirror.asi` | `%GAME%\` |
| `update\pc\textures\gunplay.wtd` | `%GAME%\update\pc\textures\` |

### 4.2 Liberty Loadout 0.21.0

Source: <https://www.nexusmods.com/gta4/mods/1226>

| File / folder | Destination |
|---|---|
| `LibertyLoadout.asi` | `%GAME%\plugins\` |
| `LibertyLoadout.ini` | `%GAME%\plugins\` |
| `LibertyLoadout\` | `%GAME%\plugins\` |

> In this build `EnableWeaponWheel TRUE`, `Theme Modern`, `WeaponIcons Color`: **Liberty Loadout** owns the weapon wheel on Tab/LB. Gunplay's items wheel moved to F6/R3 so armour/med kits/flashlight are still available.

### 4.3 iFruit Phone 1.2.3

Source: <https://www.nexusmods.com/gta4/mods/1782>

Copy the archive contents to `%GAME%\`:

- `iFruitRT.asi`
- `scripts\iFruitOS.cs`, `iFruitGal.bin`, `iFruitStock\`
- `update\ModernPhone\IV\ModernPhone.img`
- `update\pc\textures\ifruit_*.wtd`
- `rtx_comp\` (only needed for RTX Remix)

### 4.4 HD Weapons Pack 1.0.0

Source: <https://www.nexusmods.com/gta4/mods/967>

| File | Destination |
|---|---|
| `weapons.img` | `%GAME%\update\pc\models\cdimages\` |
| `hud.wtd` | `%GAME%\update\pc\textures\` |
| TLAD / TBoGT `hud.wtd`, `weapons_e1.img`, `weapons_e2.img` | `%GAME%\update\TLAD\...`, `%GAME%\update\TBoGT\...` |

Then **rename or delete**:

```
%GAME%\update\4 Higher Resolution Misc Pack\weapons_HQspec -deleteifyouhaveweaponmods.img
```

The file name is the pack author's instruction. It conflicts with the HD weapons pack.

### 4.5 City plates

| File | Destination |
|---|---|
| `LibertyCityPlates.asi` | `%GAME%\plugins\` |
| `LibertyCityPlates.txt` | `%GAME%\plugins\` |
| `update\5b ...\*.img` | kept from the base archive |

### 4.6 VI HUD 1.0.3 — installed, script layer disabled

Source: <https://www.nexusmods.com/gta4/mods/1798>

Files are installed (`VIMinimap.asi`, `VIMinimap\`, `update\pc\textures\vihud.wtd`, `viextras.wtd`), but the C# scripts (`VIHud.cs`, `VIMinimap.cs`, `VIBank.cs`, `VIExtras.cs`, …) are renamed `.off` in this build. See [09-known-issues.md](09-known-issues.md) before enabling them.

### 4.7 Personal vehicles

The personal-vehicle script is active; the dealership is disabled:

| File | Destination | Source |
|---|---|---|
| `IV.EFLC_PersonalVehicle.net.dll` | `%GAME%\scripts\` | <https://www.gtainside.com/gta4/mods/script-mods-e-g-lua-and-asi/211016-iv-eflc-personalvehicle> |
| `IV.EFLC_PersonalVehicle.ini` | `%GAME%\scripts\` | same |
| `IVCarDealers.asi.off` | `%GAME%\` | <https://www.gtainside.com/en/gta4/mods/200014-iv-car-dealers> — **disabled, crashes at `+0x21C3`** |
| `car_dealers\dealers.csv` / `dealers.conf` | `%GAME%\car_dealers\` | same |

`car_dealers\dealers.conf` keeps `show_icons = false` for any future re-test.

Controls: **P** marks/unmarks a personal vehicle. **E / Shift+E** dealership buying is offline until a stable dealer mod is installed (Scottyus1 1431, GTAMEN00 1.5, or Dealerships 1573 — see [13-personal-vehicles.md](13-personal-vehicles.md)).

Details and the upgrade path to Scottyus1's garages: [13-personal-vehicles.md](13-personal-vehicles.md).

---

## Phase 5 — Gameplay scripts

All go into `%GAME%\scripts\` unless noted.

| Script | Source | Notes |
|---|---|---|
| `DynamicScenarios.cs` + `DynamicScenarios\` | <https://www.nexusmods.com/gta4/mods/1601> | world events |
| `ChopShop.cs` + `ChopShop\` | search "ChopShop GTA IV" | car theft |
| `StopRightThere.cs` + `StopRightThere\` | <https://www.nexusmods.com/gta4/mods/1538> | police traffic stops |
| `GreetTauntRob.cs` + `GreetTauntRob\` | search "Greet Taunt Rob GTA IV" | pedestrian interaction |
| `LootDrop.cs` | search "LootDrop GTA IV" | cash/body search |
| `FistfightRandomizer.cs` | search "Fistfight Randomizer GTA IV" | unarmed variety |
| `_Euphoria.cs`, `_Fighting.cs` | base archive | ragdoll/melee tuning |
| `VRegen.cs` | search "VRegen GTA IV" | health regen |
| `WardrobeVanScript_Version2.cs` + `WardrobeOutfits\` | search "Wardrobe Van GTA IV" | mobile wardrobe |
| `WeaponRecoil.net.dll` + `WeaponRecoil.ini` | search "Real Recoil GTA IV" | recoil |
| `SpeedoMeter.net.dll` + `SpeedoMeter.ini` + `textures\` | search "Working Speedometer GTA IV" | speedometer |
| `FpsCounter.cs` | custom | top-left FPS |

### IV-SDK .NET scripts

| File | Destination |
|---|---|
| `MoveImprove.ivsdk.dll` + `MoveImprove.ini` | `%GAME%\IVSDKDotNet\scripts\` |
| `ModernDynamicCamera.ivsdk.dll` + `.ini` | `%GAME%\IVSDKDotNet\scripts\` |
| `ClonksCodingLib*.dll` | `%GAME%\IVSDKDotNet\scripts\` |

`ModernDynamicCamera.ini` ships with `EnableMod=false`; it is disabled in this build.

---

## Phase 6 — Vehicles (textures only)

Keep the base archive's:

```
update\5a Vehicle Mods\IV_Vehicle_Pack.img
update\5a Vehicle Mods\TLAD\IV_TLAD_Vehicle_Pack.img
update\5a Vehicle Mods\TBoGT\IV_TBOGT_Vehicle_Pack.img
```

That is a **texture-only** pack (138 WTDs, no WFT models). Total ~78 MB across the three images; the IV image is ~50 MB.

Do **not** add:

- GCU car pack
- GTAMEN00 car pack
- any full `vehicles.img` replacement

They crash at world build (`GTAIV.exe+0x679651`). See [09-known-issues.md](09-known-issues.md).

---

## Phase 6.5 — Bike engine sounds (installed)

Two `.ivaud` banks were replaced in `update\pc\audio\sfx\streamed_vehicles.rpf`:

| Bank | Used by | Mod |
|---|---|---|
| `1000_racebike` | NRG900 | NRG900 Sport Sound (Predrag_Nakic) |
| `600_streetbike` | PCJ | Classic Motorbike Sound (Alester / A.R. Scorpion) |

Back up the RPF first:

```powershell
Copy-Item "update\pc\audio\sfx\streamed_vehicles.rpf" `
  "_BUILD\backup-bikesounds-$(Get-Date -Format yyyyMMdd-HHmmss)\streamed_vehicles.rpf"
```

Inject with openrage:

```powershell
openrage --game "$GAME" put "1000_racebike.ivaud" `
  "pc/audio/sfx/streamed_vehicles.rpf/streamed_vehicles/1000_racebike"
openrage --game "$GAME" put "600_streetbike.ivaud" `
  "pc/audio/sfx/streamed_vehicles.rpf/streamed_vehicles/600_streetbike"
```

`openrage` writes into the `update` folder. Verify with `openrage extract` and compare SHA-256.

Details and the mapping table: [14-bikes.md](14-bikes.md).

---

## Phase 7 — Handling V9 (cars and bikes)

1. Copy `scripts\handling-v9.ps1` anywhere.
2. Ensure the stock files exist:
   - `%GAME%\common\data\handling.dat`
   - `%GAME%\TLAD\common\data\handling.dat`
   - `%GAME%\TBoGT\common\data\handling.dat`
3. Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\handling-v9.ps1 -Apply
```

It reads the stock values, writes to:

```
%GAME%\update\common\data\handling.dat
%GAME%\update\TLAD\common\data\handling.dat
%GAME%\update\TBoGT\common\data\handling.dat
```

and creates `_BUILD\backup-handling-v9-<timestamp>\`.

Expected output: **145 rows + 30 lean lines** (cars + bikes). Details and the tuning model: [04-driving.md](04-driving.md) and [14-bikes.md](14-bikes.md).

---

## Phase 8 — Configs

Copy the reference configs from [`configs/`](../configs/) to the paths in [`configs/README.md`](../configs/README.md). The important non-default ones:

| File | Why it matters |
|---|---|
| `plugins\GTAIV.EFLC.FusionFix.ini/.cfg` | frame cap 97, shadows, Solitude-compatible post FX |
| `plugins\DLSS-IV.cfg` | FSR 4, Quality, sharpness 0.2 |
| `plugins\LibertyLoadout.ini` | radio wheel on, weapon wheel off |
| `plugins\ProjectThunderCE.ini` | toned-down thunder |
| `scripts\Gunplay.ini` | wheel/reticles/Focus |
| `scripts\WeaponRecoil.ini` | recoil |
| `IVSDKDotNet\scripts\MoveImprove.ini` | movement |
| `dxvk.conf`, `d3d9.cfg` | Vulkan + frame latency |

---

## Phase 9 — First boot

1. Launch via Steam or `PlayGTAIV.exe`.
2. Set the in-game display/graphics options from [03-graphics.md](03-graphics.md).
3. Wait 1–2 minutes at first spawn for shader compilation.
4. Check the log lines in [10-verification.md](10-verification.md).
5. Run `scripts\verify-install.ps1` for a file/config check.

If it fails, use the rollback list in [09-known-issues.md](09-known-issues.md): remove one ASI at a time, starting with the optional ones.

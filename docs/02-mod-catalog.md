# 02 — Mod catalog

Every component in the build, with the path it occupies, its config, and whether it is **active**. Versions come from the running logs or the file's own header, not from memory.

`%GAME%` = the folder containing `GTAIV.exe`.

---

## Foundation

| Mod | Version | Author / source | Purpose | Install path | Config | Status |
|---|---|---|---|---|---|---|
| GTA IV: The Complete Edition | **1.2.0.59** | Rockstar / Steam | base game | — | — | active |
| Liberty Drag-and-Drop — Faithful Complete Edition | **23.11.2026 hotfix** | Gillian's guide · <https://gillian-guide.github.io/drag-and-drop-archive/> | base modpack (world, textures, audio, QoL) | over `%GAME%` | — | active |
| Ultimate ASI Loader | bundled | ThirteenAG | loads `.asi` | `%GAME%\dinput8.dll` | — | active |
| FusionFix | **5.1.2.0** | ThirteenAG · <https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix> | CE fixes, `update/` loader, graphics, frame cap | `%GAME%\plugins\` + `%GAME%\update\GTAIV.EFLC.FusionFix\` | `plugins\GTAIV.EFLC.FusionFix.ini/.cfg` | active |
| ScriptHook (C++) | **0.5.1** | Alexander Blade | native script host | `%GAME%\ScriptHook.dll` | — | active |
| ScriptHookDotNet | **1.7.1.8 BETA** | HazardX | `.cs` script host | `%GAME%\ScriptHookDotNet.asi` | — | active, see errors |
| IV-SDK .NET | current (2025-06) | ClonkAndre · <https://github.com/ClonkAndre/IV-SDK-DotNet> | `.ivsdk.dll` script host | `%GAME%\IVSDKDotNet.asi`, `IVSDKDotNetWrapper.dll`, `IVSDK\`, `IVSDKDotNet\` | `IVSDKDotNet\config.ini` | active |
| aCompleteEditionHook | bundled | — | CE hook | `%GAME%\aCompleteEditionHook.asi` | — | active |
| `1911.dll`, `MTLX.dll` | bundled | — | base-pack runtime helpers | `%GAME%\` | — | keep |

---

## Streaming and upscaling

| Mod | Version | Author / source | Purpose | Install path | Config | Status |
|---|---|---|---|---|---|---|
| SISCO | **1.0.8** | <https://www.nexusmods.com/gta4/mods/1453> | raises streaming limits, manages the 4 GB budget, audio slots | `%GAME%\plugins\SISCO.asi` | none | active |
| DLSS-IV | **1.1.1** (build `0b83e388`) | ChunkLeChu · <https://www.nexusmods.com/gta4/mods/1430> | FSR 4 / DLSS / XeSS upscaling, HDR | `%GAME%\plugins\DLSS-IV.asi`, `%GAME%\DLSSIV\`, `%GAME%\vulkan.dll` | `plugins\DLSS-IV.cfg` | active |
| DXVK | **3.1.1** | doitsujin · <https://github.com/doitsujin/dxvk> | D3D9 → Vulkan | `%GAME%\d3d9.dll`, `%GAME%\vulkan.dll`, `%GAME%\dxvk.conf` | `dxvk.conf`, `d3d9.cfg` | active |
| ReShade 32-bit | installed | crosire · <https://reshade.me> | post-processing | `%GAME%\ReShade32.dll`, `ReShade.ini`, `ReShade32.json` | `ReShade.ini` | **not active** |
| TrueEnhanced / GTAIV-Clean | installed | ReShade presets | colour/AA preset | `%GAME%\*.ini` | `ReShade.ini` → `TrueEnhanced-Vibrant.ini` | dormant with ReShade |
| RealityIV | 1.2.2 | — | alternative visual overhaul | `%GAME%\RealityIV.asi` | `RealityIV_Loader.ini` | **disabled** (`DisableGraphicsHook=1`) |
| RealityFX | installed | — | shader add-on | `%GAME%\RealityFX.ini`, `RealityFX.addon32.off` | — | **disabled** (`.off`) |

---

## Visuals, weather, audio

| Mod | Version | Author / source | Purpose | Install path | Config | Status |
|---|---|---|---|---|---|---|
| Solitude 3 | **1.1.5** | <https://www.nexusmods.com/gta4/mods/417> | timecycle, weather, colour grading | `%GAME%\update\common\data\`, TLAD/TBoGT copies | FusionFix `ScreenFilter=5`, `SunShaftsDecay=0.86` | active |
| VolumetricLights | **2.00** | bundled with Solitude 3 | volumetric light shafts | `%GAME%\plugins\VolumetricLights.asi`, `update\1. VolumetricLights\` | `plugins\VolumetricLights.ini` | active |
| IVLodLights | installed | ThirteenAG — Project 2DFX · <https://gtaforums.com/topic/573478-project2dfx/> | distant light coronas | `%GAME%\plugins\IVLodLights.asi` | `plugins\IVLodLights.cfg` | active |
| Fusion Rain Droplets | installed | ThirteenAG · <https://github.com/ThirteenAG/FusionRainDroplets> | screen rain droplets | `%GAME%\plugins\GTAIV.FusionRainDroplets.asi` | `plugins\GTAIV.FusionRainDroplets.cfg` | active |
| Liberty's Shadows | **2.1.0** | <https://www.nexusmods.com/gta4/mods/1459> | extra night shadows | `%GAME%\plugins\OnyxOak.ExtraNightShadows.asi` | `plugins\OnyxOak.ExtraNightShadows.ini` | **fails to start** |
| Project Thunder CE | **1.9** | matiaselebi / ItsClonkAndre · <https://www.nexusmods.com/gta4/mods/1566> | lightning + directional thunder + blackouts | `%GAME%\plugins\ProjectThunderCE.asi`, `ProjectThunderCE\` | `plugins\ProjectThunderCE.ini` | active |
| Radio Restoration | installed | base pack | restores cut radio songs | `%GAME%\update\pc\audio\sfx\RADIO_RESTORATION.rpf` | — | active |
| NRG900 Sport Sound | 2023 | Predrag_Nakic · <https://www.gtainside.com/en/gta4/mods/192102-nrg900-sport-sound-mod/> | `1000_racebike` engine bank | `%GAME%\update\pc\audio\sfx\streamed_vehicles.rpf` | — | active |
| Classic Motorbike Sound (PCJ) | 2025 | Alester / A.R. Scorpion · <https://www.gtainside.com/gta4/bikes/motorcycles/208617-classic-motorbike-sound-pcj-600> | `600_streetbike` engine bank | same RPF | — | active |
| HQ Chromatic Map | **1.2** | base pack | high-res map/radar | `%GAME%\update\pc\models\cdimages\radar.img`, `frontend_360.wtd` | — | active |
| Expanded Menu Map Display | 727 | base pack | larger pause-map | `%GAME%\update\common\data\frontend_pc.dat` | — | active |
| Colored Radio Complete (CE) | installed | base pack | coloured radio HUD | `%GAME%\update\*\pc\textures\radio_hud_*.wtd` | — | active |

---

## UI and weapons

| Mod | Version | Author / source | Purpose | Install path | Config | Status |
|---|---|---|---|---|---|---|
| Gunplay | **1.4** | Deezyyyy - <https://www.nexusmods.com/gta4/mods/1790> | GTA 6-style reticles, Focus, kill cam, items wheel | `%GAME%\scripts\Gunplay.cs`, `%GAME%\GunplayMirror.asi` | `scripts\Gunplay.ini` | active; **items wheel on F6/R3** |
| Liberty Loadout | **0.21.0** | Delusional94 - <https://www.nexusmods.com/gta4/mods/1226> | **GTA V weapon wheel**, radio wheel, radio icons, flashlight, reticle | `%GAME%\plugins\LibertyLoadout.asi` + folder | `plugins\LibertyLoadout.ini`, `themes\Modern.ini` | active; **weapon wheel on (Modern/Color)** |
| iFruit Phone | **1.2.3** | itsdeeezy · <https://www.nexusmods.com/gta4/mods/1782> | modern working phone | `%GAME%\iFruitRT.asi`, `scripts\iFruitOS.cs`, `iFruitGal.bin`, `iFruitStock\`, `update\ModernPhone\`, `update\pc\textures\ifruit_*` | built-in | active |
| VI HUD | **1.0.3** | Deezyyyy · <https://www.nexusmods.com/gta4/mods/1798> | GTA VI-style HUD, 3D minimap, fuel/bank | `%GAME%\VIMinimap.asi`, `VIMinimap\`, `update\pc\textures\vihud.wtd` | `scripts\VI*.ini` | **scripts off**; `VIMinimap.asi` active |
| HD Weapons Pack | **1.0.0** | Shukhan · <https://www.nexusmods.com/gta4/mods/967> | coloured HD weapon icons + HUD | `%GAME%\update\pc\models\cdimages\weapons.img`, `update\pc\textures\hud.wtd`, TLAD/TBoGT equivalents | — | active |
| Liberty City Plates | installed | <https://www.nexusmods.com/gta4/mods/875> · <https://github.com/ImpossibleEchoes/LibertyCityPlates> | city licence plates | `%GAME%\plugins\LibertyCityPlates.asi`, `update\5b ...\*.img` | `plugins\LibertyCityPlates.txt` | active |
| Speedometer | installed | Kunar26 · <https://www.nexusmods.com/gta4/mods/1749> | HUD speedometer | `%GAME%\scripts\SpeedoMeter.net.dll`, `textures\speedometer\` | `scripts\SpeedoMeter.ini` | active |
| FPS counter | custom | — | top-left FPS | `%GAME%\scripts\FpsCounter.cs` | — | active |
| Weapon Recoil | installed | Real Recoil Enhanced CE · <https://www.nexusmods.com/gta4/mods/1220> | recoil + accuracy | `%GAME%\scripts\WeaponRecoil.net.dll` | `scripts\WeaponRecoil.ini` | active |

---

## Gameplay scripts

| Mod | Version | Author / source | Purpose | Config | Status |
|---|---|---|---|---|---|
| Dynamic Scenarios | 1 | auto / mortaIman · <https://www.nexusmods.com/gta4/mods/1601> | CIT heists, drug deals, traffic stops | `scripts\DynamicScenarios\DynamicScenarios.ini` | active |
| ChopShop | installed | <https://www.nexusmods.com/gta4/mods/1595> | steal-and-sell cars | `scripts\ChopShop\locations.txt` | active |
| Stop Right There | installed | MortalMan · <https://www.nexusmods.com/gta4/mods/1538> | police traffic stops | `scripts\StopRightThere\config.ini` | active |
| Greet Taunt Rob | 1 | MortalMan · <https://www.nexusmods.com/gta4/mods/1530> | pedestrian interaction | `scripts\GreetTauntRob\replies.txt` | active |
| LootDrop | installed | — | cash pickups + body search | — | active |
| Fistfight Randomizer | installed | — | unarmed variety | — | active |
| Euphoria | installed | base pack | ragdoll/KO tuning | `scripts\_Euphoria.cs` | active |
| Fighting | installed | base pack | melee tuning | `scripts\_Fighting.cs` | active |
| VRegen | 1.2 | <https://www.nexusmods.com/gta4/mods/1706> | health regeneration | - | active |
| Wardrobe Van | installed | Enhanced Wardrobe · <https://www.nexusmods.com/gta4/mods/1698> | mobile wardrobe | `scripts\WardrobeOutfits\Settings.txt` | active |
| MoveImprove | 2.5 | LotsofEds · <https://github.com/LotsofEds/MoveImproveIV-SDK> | faster movement, vaulting, grabs | `IVSDKDotNet\scripts\MoveImprove.ini` | active |
| Modern Dynamic Camera | 1 | <https://www.nexusmods.com/gta4/mods/1437> | dynamic camera | `IVSDKDotNet\scripts\ModernDynamicCamera.ini` | **disabled** (`EnableMod=false`) |
| LocalDentIV | **1.2.3** | benzodm · <https://www.nexusmods.com/gta4/mods/1567> | hood/trunk bending, bumper detachment | none | active |
| Proper Cover and Drive-By | installed | TuckerJones · <https://www.nexusmods.com/gta4/mods/1608> | cover peek, drive-by aim | `plugins\ProperCoverandDrive-By.ini` | active |
| Vehicle Cam Offset IV | 1 | oTalDoJV · <https://www.nexusmods.com/gta4/mods/1417> | per-vehicle camera distance | `plugins\VehicleCameraOffsetIV.ini` | active |

---

## Personal vehicles

| Mod | Version | Author / source | Purpose | Install path | Config | Status |
|---|---|---|---|---|---|---|
| IV Car Dealers | **1.1.0** | SixStarKing - <https://www.gtainside.com/en/gta4/mods/200014-iv-car-dealers> | buy/sell at six showrooms | `%GAME%\IVCarDealers.asi.off` | `car_dealers\dealers.conf` | **DISABLED - crashes 0xC0000005 at +0x21C3** |
| IV.EFLC_PersonalVehicle | **1.1.0.3** | SnakeSwagger - <https://www.gtainside.com/gta4/mods/script-mods-e-g-lua-and-asi/211016-iv-eflc-personalvehicle> | one persistent personal vehicle per protagonist | `%GAME%\scripts\IV.EFLC_PersonalVehicle.net.dll` | `scripts\IV.EFLC_PersonalVehicle.ini` | active |

Alternatives, not installed: **Scottyus1 Liberty City Dealerships & Garages 1.6** (Nexus 1431, garages + insurance), **GTAMEN00 Ultimate Vehicle Script 1.5** (GTAinside 223377, all-in-one), **Liberty City Vehicle Services 0.1.0** (Nexus 1818, needs SHVDN 1.7.2.0 fork). See [13-personal-vehicles.md](13-personal-vehicles.md).

---

## Driving

| Mod | Version | Purpose | Path | Status |
|---|---|---|---|---|
| Handling **V9** | this repo | feel-first car + bike grip/suspension/brake/lean model | `update\common\data\handling.dat` + TLAD/TBoGT | active |
| Custom Handling V3 | base archive | the pack's handling (replaced by V8) | same files | replaced |
| LocalDentIV | 1.2.3 | damage feel | `LocalDentIV.asi` | active |
| Vehicle Cam Offset IV | 1 | cockpit/chase camera distance | `plugins\VehicleCameraOffsetIV.ini` | active |

Details: [04-driving.md](04-driving.md).

---

## World content from the base archive

These are the numbered `update/` folders installed by Liberty Drag-and-Drop. They are listed in [08-world-textures.md](08-world-textures.md) with sizes and purpose. They are **not** separately downloaded; they come from the base archive.

| Folder | Content |
|---|---|
| `0 Minor Mods` | Beta Bank of Liberty, IAP |
| `0 Relaxed Friendships IV` | friend-call tuning |
| `1 Potential Grim` | gang/ped behaviour |
| `2a Props Restoration` | restored props |
| `2b Restored Vegetation` | vegetation |
| `2c Restored Graffiti` | graffiti |
| `3a Various Pedestrian Actions` | ped actions |
| `3b Restored Pedestrians` | cut pedestrians |
| `4 Higher Resolution Misc Pack` | misc HD textures |
| `5a Vehicle Mods` | texture-only vehicles |
| `5b GTAIV.EFLC.CityPlates` | plates |
| `6 Characters Fixes` / `6a CTO` / `6b Remastered Protagonists` | character models/textures |
| `7 Console Visuals` | console assets |
| `8 Better Vegetation` | tree LODs, grass |
| `9 Project Glass` | glass |
| `10 More Visible Interiors` | interiors |
| `Various Fixes` | map/LOD fixes |
| `VanillaHighResRoads` | 2× road textures |
| `Project Birds`, `LTA Subway Overhaul`, `ModernPhone`, `Neon City`, `MoveImprove`, `Liberty Restored` | extra world content |

---

## Tools (not part of the game)

| Tool | Use |
|---|---|
| openrage | verify IMG archives (`openrage verify <file>`) |
| fastman92 IMG Console 32 | build/verify IMG v3 |
| OpenIV | inspect/replace `update/` archives |
| GTAIVSetupUtility.exe | base-game setup utility shipped in the folder |

See [10-verification.md](10-verification.md) for the checks that matter.

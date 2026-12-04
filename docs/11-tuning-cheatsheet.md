# 11 — Tuning cheat sheet

One table for "I want to change X". All paths are relative to `%GAME%`.

## Graphics

| Want | File | Key |
|---|---|---|
| fps cap | `plugins\GTAIV.EFLC.FusionFix.ini` | `FpsLimit` (97; 60 for endgame helicopters) |
| sharper/softer shadows | same | `HighResolutionShadows`, `ForceShadowFilter`, `ExtraDynamicShadows` |
| Solitude look | `plugins\GTAIV.EFLC.FusionFix.cfg` | `ScreenFilter = 5` |
| sun shafts | `plugins\GTAIV.EFLC.FusionFix.ini` | `SunShaftsDensity = 0.9`, `SunShaftsDecay = 0.86` |
| bloom / AO / tone map | `plugins\GTAIV.EFLC.FusionFix.cfg` | `Bloom`, `AmbientOcclusion`, `ToneMapping` |
| FOV | same | `FieldOfView` (-1 default) |
| motion blur / DOF | same | `MotionBlur`, `DepthOfField` |
| upscaler / quality | `plugins\DLSS-IV.cfg` | `upscaler` (1=FSR), `quality` (1=Quality), `sharpness` |
| vsync / latency | `dxvk.conf` | `d3d9.presentInterval`, `d3d9.maxFrameLatency` |
| shader stutter | `dxvk.conf` | `dxvk.enableGraphicsPipelineLibrary = False` |
| fog reach | `plugins\GTAIV.EFLC.FusionFix.ini` | `VolFogFarClip` |
| rain density | `plugins\GTAIV.FusionRainDroplets.cfg` | `MaxDrops`, `MaxMovingDrops` |
| distant lights | `plugins\IVLodLights.cfg` | `CoronaRadiusMultiplier`, `DrawDistance` |

## Driving

| Want | File | Key |
|---|---|---|
| grip / slide / springs / CoM / brakes | `scripts\handling-v9.ps1` | `$classes` table, then re-run |
| bike grip / spring / lock / CoM | `scripts\handling-v9.ps1` | `$bikes` table |
| bike lean / MaxLean / StickLean | `scripts\handling-v9.ps1` | `$leanSport`, `$leanCruiser` |
| per-car exception | same | add/edit the name map |
| revert | `_BUILD\backup-handling-v9-*` | copy back |

See [04-driving.md](04-driving.md) for the symptom → knob table.

## Audio and weather

| Want | File | Key |
|---|---|---|
| bolt rate | `plugins\ProjectThunderCE.ini` | `SpawnChancePercentageOngoing` |
| thunder volume | same | `Volume` |
| indoor muffle | same | `InteriorMuffle` |
| explosion distance | same | `MinDistanceToPlayer` |
| rumble | same | `[Rumble] Strength`, `MaxDistance` |
| NRG/PCJ engine sound | `update\pc\audio\sfx\streamed_vehicles.rpf` | replace `1000_racebike` / `600_streetbike` with openrage |
| bike sound too loud/quiet | `vehicles.ide` GameName | swap to another bike bank (changes the display name) |

## UI and weapons

| Want | File | Key |
|---|---|---|
| weapon wheel (Tab/LB) | `plugins\LibertyLoadout.ini` + `themes\Modern.ini` | `Theme`, `EnableWeaponWheel`, radius, colours, `WeaponIcons` |
| items wheel (F6/R3) | `scripts\Gunplay.ini` | `Wheel`, `WheelKey`, `PadWheel`, `Items` |
| reticles / hit markers | `scripts\Gunplay.ini` | `Reticle`, `HitMarkers`, `IdleDot` |
| Focus | `scripts\Gunplay.ini` | `Focus`, `FocusKey`, `FocusSeconds` |
| item slots | `scripts\Gunplay.ini` | `Items`, `ItemMax` |
| aim camera | `scripts\Gunplay.ini` | `Camera`, `AimDolly`, `RifleDolly`, `AimFov` |
| **weapon wheel** look | `plugins\LibertyLoadout\themes\Modern.ini` | radius, wedge colours, icons |
| radio wheel look | same | same theme |
| weapon wheel on/off | `plugins\LibertyLoadout.ini` | `EnableWeaponWheel` |
| radio wheel on/off | same | `EnableRadioWheel` |
| phone | `scripts\iFruitOS.cs` | built-in; no INI |
| speedometer | `scripts\SpeedoMeter.ini` | position, colours, units |
| recoil | `scripts\WeaponRecoil.ini` | multipliers, accuracy |

## Cameras and movement

| Want | File | Key |
|---|---|---|
| centred car/foot camera | `plugins\GTAIV.EFLC.FusionFix.cfg` | `CenteredVehCam`, `CenteredFootCam` |
| per-vehicle camera distance | `plugins\VehicleCameraOffsetIV.ini` | category sections |
| cover/drive-by | `plugins\ProperCoverandDrive-By.ini` | keys/settings |
| movement | `IVSDKDotNet\scripts\MoveImprove.ini` | `TighterTurns`, `InAirControl`, animation speeds |
| dynamic camera | `IVSDKDotNet\scripts\ModernDynamicCamera.ini` | `EnableMod` (currently false) |

## Gameplay

| Want | File | Key |
|---|---|---|
| random events | `scripts\DynamicScenarios\DynamicScenarios.ini` | `CashVan`, `DrugDeal`, `Driveby`, `TrafficStop`, timers |
| police stops | `scripts\StopRightThere\config.ini` | `SpeedLimit`, `StopChance` |
| wardrobe prices | `scripts\WardrobeOutfits\Settings.txt` | `Price.*`, `EnableVans` |
| bank | `scripts\VIBank.ini` | `Cap`, `CardPayment` (VI HUD scripts are off) |
| VI HUD | `scripts\VIHud.ini` | `Enabled` (script is `.off`) |

## Personal vehicles

| Want | File | Key |
|---|---|---|
| buy price (**dealership disabled**) | `car_dealers\dealers.conf` | `price_rate_buy` |
| sell price (**dealership disabled**) | same | `price_rate_sell` |
| map icons (**keep false**) | same | `show_icons` |
| personal-vehicle key | `scripts\IV.EFLC_PersonalVehicle.ini` | `Key` |
| blip name / colour | same | `BlipName`, `BlipColor` |

## Streaming

| Want | Action |
|---|---|
| more stable memory | lower Vehicle Density (44 → 30), View/Detail Distance (49 → 40) |
| free ~1.85 GB | remove `update\VanillaHighResRoads` |
| free ~870 MB | remove `6a Character Texture Overhaul` / `6 Characters Fixes` |
| vehicle budget | leave to SISCO; do **not** set FusionFix `VehicleBudget` |
| car models | do **not** add a `vehicles.img` model archive |

## Keybinds

| Key | Action |
|---|---|
| Tab (hold) | Liberty weapon wheel |
| F6 / R3 | Gunplay items wheel |
| Tab (tap) | holster |
| Q (wheel open) | items tab |
| Caps Lock | Focus |
| E (aiming) | shoulder swap |
| Up arrow | iFruit |
| Ctrl+F7 | Project Thunder menu |
| F2 | iFruit record |
| F4 | IV-SDK console |
| Ctrl+F11 | reload IV-SDK scripts |

# 07 — Gameplay scripts

ScriptHookDotNet 1.7.1.8 loads **15 scripts** in this build:

```
SpeedoMeter · WeaponRecoil · ChopShop · DynamicScenarios ·
FistfightRandomizer · FpsCounter · GreetTauntRob · Gunplay ·
iFruitOS · LootDrop · StopRightThere · VRegen ·
WardrobeVanScript · Euphoria · Fighting
```

All 15 start successfully. The log then shows repeated `NetHook.Tick` access violations (see the end of this page).

---

## World events

### Dynamic Scenarios

Source: <https://www.nexusmods.com/gta4/mods/1601>

Files: `scripts\DynamicScenarios.cs`, `scripts\DynamicScenarios\` (points, sounds, fonts, `DynamicScenarios.ini`).

Live highlights:

| Setting | Value |
|---|---|
| `CashVan` | true |
| `DrugDeal` | true |
| `Driveby` | true |
| `TrafficStop` | **false** (Stop Right There covers it) |
| `DrunkBum` | true |
| `ScenarioTimerMinutes` | 4 |
| `ScenarioChance` | 100 |
| `TriggerDistance` | 250 |
| `OffscreenRadius` | 20 |
| `StartDistance` | 30 |
| `DeleteDistance` | 275 |
| `RearmDistance` | 200 |
| `VanModel` | `STOCKADE` |
| `GetawayModels` | `SULTAN,PRES,PMP600,BURRITO` |
| `GetawaySpeed` | 28 |
| `BlipName` | `Random Event` |

Known gap: the native prompt needs two GXT entries (`DSC_LOOT`, `DSC_DRUGS`) that are not added, so the prompt can show blank/raw text. The scenario itself works.

### ChopShop

Files: `scripts\ChopShop.cs`, `scripts\ChopShop\locations.txt`.

Steal-and-sell cars at fixed locations. No INI; the location list is the tuning file.

### Stop Right There

Source: <https://www.nexusmods.com/gta4/mods/1538>

Files: `scripts\StopRightThere.cs`, `scripts\StopRightThere\` (sounds, `config.ini`, `replies.txt`).

```ini
SpeedLimit = 45
StopChance = 50
```

Speed past a cop above 45 (game units) and there is a 50 % chance of a traffic stop. Cooperate, pay the ticket, or flee.

### Greet / Taunt / Rob

Files: `scripts\GreetTauntRob.cs`, `scripts\GreetTauntRob\` (IV / TLAD / TBoGT voice lines, `replies.txt`, `factions.txt`).

Pedestrian interaction with per-episode voice sets.

### LootDrop

File: `scripts\LootDrop.cs`.

Kill cash prop + sound; hold **E** on a body to search it.

---

## Player systems

### MoveImprove (IV-SDK .NET)

Files: `IVSDKDotNet\scripts\MoveImprove.ivsdk.dll`, `MoveImprove.ini`.

Live highlights:

| Setting | Value |
|---|---|
| `FasterJacking` | true |
| `RagdollFix` | true |
| `StunPunchEnable` | true |
| `GetUpCrouch` / `GetUpCrouchNPCs` | true |
| `TighterTurns` | true, `TurnAmount = 50` |
| `InAirControl` | true, `JumpTurnAmount = 100` |
| `ToggleSprint` / `ForceRun` | true |
| `SprintToVehicles` | true |
| `ExtraStaminaDrain` | true |
| `Improve180Turn` | true |
| `GrabEnable` | true, `GrabKey = 23` (H?), `GrabHealthThresh = 130` |
| `JumpFromLedges` | true |
| Animation speeds | combat roll 1.3, pickup 1.5, climb 1.25, peek 1.5, cover turn 2.0, crouch 1.5, holster 1.5 |

### Modern Dynamic Camera — disabled

Files: `IVSDKDotNet\scripts\ModernDynamicCamera.ivsdk.dll`, `.ini`.

`EnableMod=false`. The INI is a full preset (close/middle/far cameras per gait) if you want to try it; set `EnableMod=true` and test.

### VRegen

File: `scripts\VRegen.cs`. Health regeneration.

### Wardrobe Van

Files: `scripts\WardrobeVanScript_Version2.cs`, `scripts\WardrobeOutfits\`.

Live highlights:

```
ControlsDisplay=FusionFix
Price.UpperBody=140-280
Price.LowerBody=140-280
Price.Feet=105-210
Price.Props=55-110
HostilePriceMultiplier=2.25
DealerCash=25-200
KeepOutfitAfterDeath=1
EnableSafehouseWardrobes=1
EnableVans=1
DisableDuringMissions=1
TailorBlips=1
```

### Weapon Recoil

Files: `scripts\WeaponRecoil.net.dll`, `WeaponRecoil.ini`.

```
Universal Multiplier = 0.75
Recoil Amount = 0.85
Shotgun Recoil Multiplier = 9
Camera Shake Amount = 0.5
Vehicle Camera Recoil = yes
Vehicle Shake Amplitude = 0.08
Vehicle Heading Kick = no
Fire Rate Normalization = 0.5
Burst Pitch Ceiling = 10.0
Burst Reset Time = 350
Adjust Accuracy = yes
Blind Fire Accuracy Multiplier = 3.0
Blind DriveBy Accuracy Multiplier = 2.7
DriveBy Accuracy Multiplier = 1.2
Adjust Reticle = yes
Reticle Multiplier = 0.85
```

### Speedometer

Files: `scripts\SpeedoMeter.net.dll`, `SpeedoMeter.ini`, `scripts\textures\speedometer\`.

Live highlights: `speedunit=false` (km/h display off? the mod's own unit switch), `autoload=true`, scale radius 0.100, night mode on, amber night colour `255,236,139`, needle red `255,64,64`.

### FPS counter

File: `scripts\FpsCounter.cs`. Top-left, scale 0.26.

---

## Combat / damage

### Proper Cover and Drive-By

Source: <https://www.nexusmods.com/gta4/mods/1608>

Files: `plugins\ProperCoverandDrive-By.asi`, `.ini`.

Adds cover peek, aim-before-shoot drive-by, weapon switching while aiming, shoulder swap (**E** / LB while aiming), and NPC reactions to a drawn gun.

### LocalDentIV

Source: <https://www.nexusmods.com/gta4/mods/1567>

File: `LocalDentIV.asi` (root, not `plugins\`).

Adds hood/trunk creases and physical bumper detachment to stock vehicles. It does **not** edit models or `GTAIV.exe`; detached fragments are game-owned. Works best with stock models — replacement models are not guaranteed.

### Euphoria / Fighting

Files: `scripts\_Euphoria.cs`, `scripts\_Fighting.cs`.

Base-pack ragdoll and melee tuning. Live Euphoria values from the build notes: KO 0, stun 30, velocity 3.6.

### Fistfight Randomizer

File: `scripts\FistfightRandomizer.cs`. Varies unarmed opponents.

---

## Personal vehicles

Not a single all-in-one; two small mods:

| Mod | Files | Role |
|---|---|---|
| IV Car Dealers 1.1.0 | `IVCarDealers.asi`, `car_dealers\` | buy/sell at six showrooms |
| IV.EFLC_PersonalVehicle 1.1.0.3 | `scripts\IV.EFLC_PersonalVehicle.net.dll` + `.ini` | one persistent personal car per protagonist |

Controls: **E** to start a deal, **Shift+E** to buy/sell, **Backspace** to bargain, **P** to mark/unmark a personal vehicle.

Full details, alternatives and the Scottyus1 garage upgrade: [13-personal-vehicles.md](13-personal-vehicles.md).

---

## Cameras

### Vehicle Cam Offset IV

Source: <https://www.nexusmods.com/gta4/mods/1417>

Files: `plugins\VehicleCameraOffsetIV.asi`, `.ini`.

Per-vehicle camera distance, useful with a high FusionFix FOV. The INI is grouped by vehicle category; the reference value uses a 1.80 anchor for the Presidente.

### FusionFix camera

`GTAIV.EFLC.FusionFix.cfg` has `CenteredVehCam=1`, `CenteredFootCam=1`, `FieldOfView=-1`. These remove the vanilla off-centre camera and keep the default FOV.

---

## SkripHookDotNet access violations

`ScriptHookDotNet.log` ends with repeated:

```
Error during NetHook.Tick:
System.AccessViolationException: Attempted to read or write protected memory.
  at Scripting.NativeContext2.Invoke(...)
  at GTA.Native.Function.BaseCall(...)
  at GTA.ScriptDomain.RemoteEvent(...)
```

Timestamps in the reference session: 21:29:43, 21:35:21, 21:35:57, 21:38:05. The game kept running.

This is a script calling a native with bad arguments (or after the game tore down a resource). The stack does not name the script. If it becomes a crash rather than a logged error, isolate by moving scripts out in batches:

1. Keep `Gunplay`, `iFruitOS`, `SpeedoMeter`, `WeaponRecoil`.
2. Add `DynamicScenarios`, `StopRightThere`, `ChopShop`, `GreetTauntRob`, `LootDrop`.
3. Add `WardrobeVanScript`, `VRegen`, `FistfightRandomizer`, `Euphoria`, `Fighting`.

The most likely contributors are the scripts that call natives every tick with world objects (`DynamicScenarios`, `StopRightThere`, `GreetTauntRob`).

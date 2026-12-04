# Config reference copies

These are the values that were live on **2026-12-03 21:24**. They are reference copies, not installers. Copy a file to the destination shown; keep the original as `.bak` if you are experimenting.

Paths use `%GAME%` = the folder containing `GTAIV.exe`.

## Root

| Repo file | Destination |
|---|---|
| `root\d3d9.cfg` | `%GAME%\d3d9.cfg` |
| `root\dxvk.conf` | `%GAME%\dxvk.conf` |
| `root\ReShade.ini` | `%GAME%\ReShade.ini` |
| `root\ReShade32.json` | `%GAME%\ReShade32.json` |
| `root\TrueEnhanced.ini` | `%GAME%\TrueEnhanced.ini` |
| `root\TrueEnhanced-Vibrant.ini` | `%GAME%\TrueEnhanced-Vibrant.ini` |
| `root\GTAIV-Clean.ini` | `%GAME%\GTAIV-Clean.ini` |
| `root\RealityFX.ini` | `%GAME%\RealityFX.ini` |
| `root\RealityIV_Preset.ini` | `%GAME%\RealityIV_Preset.ini` |
| `root\RealityIV_Loader.ini` | `%GAME%\RealityIV_Loader.ini` |
| `root\car_dealers-dealers.conf` | `%GAME%\car_dealers\dealers.conf` |

`root\README.txt` (iFruit), `root\LICENSES.txt` (VI HUD) and `root\ScriptHookDotNet.readme.txt` are reference documentation, not configs to copy.

## Plugins

| Repo file | Destination |
|---|---|
| `plugins\GTAIV.EFLC.FusionFix.ini` | `%GAME%\plugins\GTAIV.EFLC.FusionFix.ini` |
| `plugins\GTAIV.EFLC.FusionFix.cfg` | `%GAME%\plugins\GTAIV.EFLC.FusionFix.cfg` |
| `plugins\DLSS-IV.cfg` | `%GAME%\plugins\DLSS-IV.cfg` |
| `plugins\LibertyLoadout.ini` | `%GAME%\plugins\LibertyLoadout.ini` |
| `plugins\themes\Liberty.ini` | `%GAME%\plugins\LibertyLoadout\themes\Liberty.ini` |
| `plugins\themes\Modern.ini` | `%GAME%\plugins\LibertyLoadout\themes\Modern.ini` |
| `plugins\themes\GTAV.ini` | `%GAME%\plugins\LibertyLoadout\themes\GTAV.ini` |
| `plugins\themes\README.txt` | `%GAME%\plugins\LibertyLoadout\themes\README.txt` |
| `plugins\LibertyLoadout-icons-README.txt` | `%GAME%\plugins\LibertyLoadout\icons\README.txt` |
| `plugins\ProjectThunderCE.ini` | `%GAME%\plugins\ProjectThunderCE.ini` |
| `plugins\OnyxOak.ExtraNightShadows.ini` | `%GAME%\plugins\OnyxOak.ExtraNightShadows.ini` |
| `plugins\VolumetricLights.ini` | `%GAME%\plugins\VolumetricLights.ini` |
| `plugins\IVLodLights.cfg` | `%GAME%\plugins\IVLodLights.cfg` |
| `plugins\GTAIV.FusionRainDroplets.cfg` | `%GAME%\plugins\GTAIV.FusionRainDroplets.cfg` |
| `plugins\VehicleCameraOffsetIV.ini` | `%GAME%\plugins\VehicleCameraOffsetIV.ini` |
| `plugins\ProperCoverandDrive-By.ini` | `%GAME%\plugins\ProperCoverandDrive-By.ini` |
| `plugins\ConsoleSelectMenuIV.ini` | `%GAME%\plugins\ConsoleSelectMenuIV.ini` (mod is `.off`) |
| `plugins\LibertyCityPlates.txt` | `%GAME%\plugins\LibertyCityPlates.txt` |

## Scripts

| Repo file | Destination |
|---|---|
| `scripts\Gunplay.ini` | `%GAME%\scripts\Gunplay.ini` |
| `scripts\SpeedoMeter.ini` | `%GAME%\scripts\SpeedoMeter.ini` |
| `scripts\WeaponRecoil.ini` | `%GAME%\scripts\WeaponRecoil.ini` |
| `scripts\VIBank.ini` | `%GAME%\scripts\VIBank.ini` (script `.off`) |
| `scripts\VIExtras.ini` | `%GAME%\scripts\VIExtras.ini` (script `.off`) |
| `scripts\VIHud.ini` | `%GAME%\scripts\VIHud.ini` (script `.off`) |
| `scripts\VIMinimap.ini` | `%GAME%\scripts\VIMinimap.ini` (script `.off`) |
| `scripts\VIRadio.ini` | `%GAME%\scripts\VIRadio.ini` (script `.off`) |
| `scripts\DynamicScenarios-DynamicScenarios.ini` | `%GAME%\scripts\DynamicScenarios\DynamicScenarios.ini` |
| `scripts\StopRightThere-config.ini` | `%GAME%\scripts\StopRightThere\config.ini` |
| `scripts\WardrobeOutfits-Settings.txt` | `%GAME%\scripts\WardrobeOutfits\Settings.txt` |
| `scripts\IV.EFLC_PersonalVehicle.ini` | `%GAME%\scripts\IV.EFLC_PersonalVehicle.ini` |

## IV-SDK .NET

| Repo file | Destination |
|---|---|
| `ivsdk\config.ini` | `%GAME%\IVSDKDotNet\config.ini` |
| `ivsdk\scripts-ModernDynamicCamera.ini` | `%GAME%\IVSDKDotNet\scripts\ModernDynamicCamera.ini` |
| `ivsdk\scripts-MoveImprove.ini` | `%GAME%\IVSDKDotNet\scripts\MoveImprove.ini` |

---

## Notes

- `GTAIV.EFLC.FusionFix.cfg` is normally written by the in-game menu. Copying the reference file is safe, but launching the game may rewrite it.
- `LibertyLoadout.ini` has `WatchSettingsFiles TRUE`; edits apply live while the game is running.
- `Gunplay.ini` is read at script start. Reload scripts (`Ctrl+F11` for IV-SDK, or restart) after editing.
- `ProjectThunderCE.ini` is read at game start.
- Logs and backups (`*.log`, `*.bak`, `_BUILD`) are intentionally excluded from this folder.

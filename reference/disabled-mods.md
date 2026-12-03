# Disabled and parked content

Everything here is present on disk but **not loaded**, with the reason. This is the list to check when someone asks "why isn't X working?".

## Renamed `.off` in the game folder

| File | Reason |
|---|---|
| `RealityFX.addon32.off` | RealityFX visual add-on disabled; no graphics hook |
| `WeaponAnimations.asi.off` | Animated Weapons 3.0 crash (animation-group ids) |
| `plugins\ConsoleSelectMenuIV.asi.off` | console select menu not used |
| `plugins\FirstPersonCutscene.asi.off` | first-person cutscenes not used |
| `plugins\FirstPersonCutscene.ini.off` | same |
| `scripts\VIBank.cs.off` | VI HUD script layer disabled |
| `scripts\VIExtras.cs.off` | VI HUD script layer disabled |
| `scripts\VIFuel.cs.off` | VI HUD script layer disabled |
| `scripts\VIHud.cs.off` | VI HUD script layer disabled |
| `scripts\VIMinimap.cs.off` | VI HUD script layer disabled |
| `scripts\VIOptions.cs.off` | VI HUD script layer disabled |
| `scripts\VIPolice.cs.off` | VI HUD script layer disabled |
| `scripts\VIRadio.cs.off` | VI HUD script layer disabled |
| `scripts\VISkills.cs.off` | VI HUD script layer disabled |

## Parked in `_BUILD\disabled`

| Folder | Contents | Reason |
|---|---|---|
| `aw3` | Animated Weapons IMGs (`WA.IV.img`, `WA.TLAD.img`, `WA.TBoGT.img`) | crash |
| `dayl` | DayL `snow.dat`, `halloween.dat`, `timecyclemodifiers*`, `skydome.wtd`, `lights_occluders.wtd` | conflicts with Solitude 3; removed so Solitude owns the timecycle |
| `gcu-img` | GCU `IV_Vehicle_Pack.img` (191.7 MB) | car model pack crash |
| `gtamen-vehicles.img` | GTAMEN00 vehicle archive (223.5 MB) | car model pack crash |
| `gt-curated-img` | GTAMEN curated archive (121.8 MB) | car model pack crash |
| `rep_vehicles.img` | another vehicle archive (193 MB) | car model pack crash |
| `greenveg` | GreenVegMix + `ext_veg.ide` | rejected vegetation/grass pack |
| `neon-folder` / `neon-overlay` | Neon City building textures (215 MB overlay) | disabled |
| `quickgps` | QuickGPS 1.3.0 (`QuickGPS.net.dll`, `.ini`) | removed from active scripts |
| `reshade-broken` | `RadiantGI.fx`, `SnowScape.fx` | ReShade shaders that did not work |

## Installed but inert

| Component | Why |
|---|---|
| ReShade | not injected in the current chain (no ReShade lines in the DXVK log) |
| RealityIV | `DisableGraphicsHook=1` |
| Liberty's Shadows | `STARTUP_FAILURE` with FusionFix 5.1.2 |
| Modern Dynamic Camera | `EnableMod=false` |
| Liberty Loadout settings menu | mod bug (`cannot open blocked=none`) |
| Liberty Loadout weapon wheel | `EnableWeaponWheel FALSE` (Gunplay owns it) |
| VI HUD scripts | `.off` |

## Rejected by decision

These were evaluated and deliberately not installed:

- Crime and Consequence
- enRAGE
- ActivitiesPlus
- Liberty Tweaks
- Liberty Unlocked
- VAmbience
- Project V
- VI HUD as the active HUD (installed, script layer off)
- parkour
- dual wield
- DualSense features
- extra popcycle density
- the rejected grass/vegetation pack

The base archive's `8 Better Vegetation` is a different, lighter pack and **is** installed.

## Restore a parked item

Example: re-enable First Person Cutscene.

```powershell
Rename-Item "plugins\FirstPersonCutscene.asi.off" "FirstPersonCutscene.asi"
Rename-Item "plugins\FirstPersonCutscene.ini.off" "FirstPersonCutscene.ini"
```

Example: re-enable the VI HUD script layer.

```powershell
Get-ChildItem "scripts\VI*.cs.off" | ForEach-Object {
  Rename-Item $_.FullName ($_.Name -replace '\.off$','')
}
```

Do one at a time and watch `ScriptHookDotNet.log`; the VI HUD scripts are the layer that was unstable, not `VIMinimap.asi`.

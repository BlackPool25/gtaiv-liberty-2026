# Installed file tree (key paths)

Reference root: `D:\Games\GTAIV-1.2.0.59` (28.1 GB, ~6,176 files).

```
GTAIV-1.2.0.59\
├─ GTAIV.exe                     1.2.0.59, 28,225,536 B
├─ PlayGTAIV.exe
├─ dinput8.dll                   Ultimate ASI Loader
├─ d3d9.dll                      DXVK 3.1.1 front-end
├─ vulkan.dll                    DXVK 3.1.1 backend (DLSS-IV)
├─ d3d9.cfg                      API=1 (Vulkan)
├─ dxvk.conf
├─ ReShade32.dll                 ReShade (not active)
├─ ReShade.ini / ReShade32.json
├─ RealityIV.asi / RealityIV_*.ini
├─ RealityFX.ini / RealityFX.addon32.off
├─ LocalDentIV.asi
├─ IVCarDealers.asi                buy/sell at showrooms
├─ car_dealers\                    dealers.csv, dealers.conf
├─ GunplayMirror.asi
├─ iFruitRT.asi
├─ IVSDKDotNet.asi / IVSDKDotNetWrapper.dll/xml
├─ ScriptHook.dll
├─ ScriptHookDotNet.asi
├─ VIMinimap.asi
├─ aCompleteEditionHook.asi
├─ 1911.dll / MTLX.dll / binkw32.dll / steam_api.dll / socialclub.dll
│
├─ plugins\
│  ├─ GTAIV.EFLC.FusionFix.asi/.ini/.cfg
│  ├─ DLSS-IV.asi/.cfg
│  ├─ SISCO.asi
│  ├─ LibertyLoadout.asi/.ini
│  │  └─ LibertyLoadout\themes\*, icons\, sounds\
│  ├─ ProjectThunderCE.asi/.ini
│  │  └─ ProjectThunderCE\Audio\, Thunder\, Data\
│  ├─ OnyxOak.ExtraNightShadows.asi/.ini     (fails to start)
│  ├─ VolumetricLights.asi/.ini
│  ├─ IVLodLights.asi/.cfg/.dat
│  ├─ GTAIV.FusionRainDroplets.asi/.cfg
│  ├─ VehicleCameraOffsetIV.asi/.ini
│  ├─ ProperCoverandDrive-By.asi/.ini
│  ├─ LibertyCityPlates.asi/.txt
│  ├─ ConsoleSelectMenuIV.ini                (asi is .off)
│  └─ FirstPersonCutscene.*                  (.off)
│
├─ scripts\
│  ├─ Gunplay.cs / Gunplay.ini
│  ├─ iFruitOS.cs / iFruitGal.bin / iFruitStock\
│  ├─ DynamicScenarios.cs / DynamicScenarios\
│  ├─ ChopShop.cs / ChopShop\
│  ├─ StopRightThere.cs / StopRightThere\
│  ├─ GreetTauntRob.cs / GreetTauntRob\
│  ├─ LootDrop.cs
│  ├─ FistfightRandomizer.cs
│  ├─ VRegen.cs
│  ├─ IV.EFLC_PersonalVehicle.net.dll/.ini   personal vehicle
│  ├─ WardrobeVanScript_Version2.cs / WardrobeOutfits\
│  ├─ WeaponRecoil.net.dll / WeaponRecoil.ini
│  ├─ SpeedoMeter.net.dll / SpeedoMeter.ini / textures\
│  ├─ FpsCounter.cs
│  ├─ _Euphoria.cs / _Fighting.cs
│  ├─ VI*.cs.off                            (VI HUD script layer off)
│  └─ VI*.ini                               (reference)
│
├─ IVSDKDotNet\
│  ├─ config.ini
│  ├─ bin\ScriptHookDotNet.dll, Newtonsoft.Json.dll
│  └─ scripts\
│     ├─ MoveImprove.ivsdk.dll / MoveImprove.ini
│     ├─ ModernDynamicCamera.ivsdk.dll / .ini   (EnableMod=false)
│     └─ ClonksCodingLib*.dll
│
├─ update\
│  ├─ common\data\
│  │  ├─ handling.dat                V9 (cars + bikes)
│  │  ├─ timecyc.dat / timecycext.dat / visualSettings.dat
│  │  ├─ vehicles.ide / cargrp.dat / popcycle.dat
│  │  ├─ gta.dat / default.dat / images registration
│  │  └─ maps\, materials\, effects\, shaders\, text\
│  ├─ pc\
│  │  ├─ models\cdimages\weapons.img, radar.img, playerped.rpf
│  │  ├─ textures\hud.wtd, gunplay.wtd, fx_rain.wtd, ifruit_*.wtd
│  │  └─ audio\sfx\RADIO_RESTORATION.rpf, resident.rpf,
│  │     streamed_vehicles.rpf (NRG/PCJ banks replaced)
│  ├─ TLAD\common\data\handling.dat, pc\textures\hud.wtd
│  ├─ TBoGT\common\data\handling.dat, pc\textures\hud.wtd
│  ├─ GTAIV.EFLC.FusionFix\*.img
│  ├─ 0 Minor Mods\ ... 10 More Visible Interiors\
│  ├─ 5a Vehicle Mods\IV_Vehicle_Pack.img (+ TLAD/TBoGT)
│  ├─ 5b GTAIV.EFLC.CityPlates\*.img
│  ├─ Various Fixes\*.img
│  ├─ VanillaHighResRoads\*.img
│  ├─ Project Glass\, Restored Pedestrians\, Console Visuals\, ...
│  └─ ModernPhone\IV\ModernPhone.img
│
├─ IVSDK\                          IV-SDK per-version configs (1070/1080/12059)
├─ DLSSIV\                         FSR/DLSS runtime
├─ reshade-shaders\                ReShade shaders (inactive)
├─ rtx_comp\                       RTX Remix add-on files
├─ RealityFX\, RealityIV_Layer\
├─ Savefiles\
└─ _BUILD\                         backups, snapshots, disabled mods
   ├─ backup-handling-v8-*\         pre-V8 restore points
   ├─ disabled\                     GCU/GTAMEN/greenveg/neon/quickgps/dayl
   └─ vanilla-backup\
```

## Notes

- `update\` is the FusionFix overlay. Data files there win over the base game.
- The numbered folders are registered by the base archive; do not rename them.
- `_BUILD\` is excluded from the repo (backups and game data).
- Logs sit next to the module that writes them: `plugins\SISCO.log`, `plugins\ProjectThunderCE.log`, `LibertyLoadout.log`, `ScriptHookDotNet.log`, `DLSS-IV.log`, `plugins\GTAIV_d3d9.log`.

# Mod versions and evidence

Versions are taken from the running logs, config headers, or the mod's own files. Where a version is not recorded anywhere, it says so rather than guessing.

| Component | Version | Evidence |
|---|---|---|
| GTA IV: The Complete Edition | 1.2.0.59 | `GTAIV.exe` 28,225,536 B; `DLSS-IV.log`: `GTAIV.exe version 1.2.0.59` |
| Liberty Drag-and-Drop | 23.11.2026 hotfix | build notes; <https://gillian-guide.github.io/drag-and-drop-archive/> |
| FusionFix | 5.1.2.0 | `DLSS-IV.log`: `GTAIV.EFLC.FusionFix.asi v5.1.2.0 loaded` |
| DLSS-IV | 1.1.1 (build `0b83e388`) | `DLSS-IV.log` header + Nexus 1430 |
| DXVK | 3.1.1 | `GTAIV_d3d9.log`: `DXVK: v3.1.1` |
| SISCO | 1.0.8 (build `f7ee2210`) | `SISCO.prev.log` |
| ScriptHookDotNet | 1.7.1.8 BETA | `ScriptHookDotNet.log` |
| C++ ScriptHook | 0.5.1 | `ScriptHookDotNet.log` |
| IV-SDK .NET | 2025-06 build | `IVSDKDotNet.asi` 447,488 B; `IVSDK\README.txt` date |
| Liberty Loadout | 0.21.0 | `LibertyLoadout.log`: `version 0.21.0` |
| Project Thunder CE | 1.9 | `ProjectThunderCE.log` |
| Gunplay | 1.4 + local `ScanPeds` guard | `Gunplay.ini` + Nexus 1790; patch backup `_BUILD\backup-gunplay-wheel-20261204-102812` |
| iFruit Phone | 1.2.3 | `README.txt` |
| VI HUD | 1.0.3 | `LICENSES.txt` / Nexus 1798 |
| HD Weapons Pack | 1.0.0 | Nexus 967 |
| LocalDentIV | 1.2.3 | Nexus 1567 |
| Liberty's Shadows | 2.1.0 | `OnyxOak.ExtraNightShadows.log`: `candidate=2.1.0` |
| IV Car Dealers | 1.1.0 — **disabled** | GTAinside 200014; crashed `IVCarDealers.asi+0x21C3`, Windows Application Error 13:09/13:54/14:18 on 2026-12-04 |
| IV.EFLC_PersonalVehicle | 1.1.0.3 | GTAinside archive `IV.EFLC_PersonalVehicle_v1.1.0.3.zip` |
| NRG900 Sport Sound | 2023 | GTAinside 192102 archive |
| Classic Motorbike Sound (PCJ) | 2025 | GTAinside 208617 archive |
| Handling V9 | this repo | generator output: 145 rows + 30 lean lines |
| Solitude 3 | 1.1.5 | build notes |
| VolumetricLights | 2.00 | build notes |
| Vehicle Cam Offset IV | 1 | Nexus 1417 |
| Proper Cover and Drive-By | not recorded | file present, Nexus 1608 |
| Dynamic Scenarios | 1 | Nexus 1601 |
| Stop Right There | not recorded | file present, Nexus 1538 |
| Greet Taunt Rob | 1 | Nexus 1530 |
| ChopShop | not recorded | Nexus 1595 |
| LootDrop | not recorded | file present |
| Fistfight Randomizer | not recorded | file present |
| VRegen | 1.2 | Nexus 1706 |
| Wardrobe Van | not recorded | Enhanced Wardrobe, Nexus 1698 |
| MoveImprove | 2.5 | GitHub LotsofEds/MoveImproveIV-SDK |
| Modern Dynamic Camera | 1.0 | build notes; disabled |
| ReShade | not recorded (`ReShade32.dll` 4,398,080 B) | `ReShade32.json` Vulkan layer manifest |
| RealityIV | 1.2.2 | build notes; disabled |
| RealityFX | not recorded | `RealityFX.addon32.off` |

## File-level verification

`reference/file-manifest.csv` lists every active plugin/script with its size and SHA-256:

```powershell
Import-Csv .\reference\file-manifest.csv |
  ForEach-Object {
    $p = Join-Path "D:\Games\GTAIV-1.2.0.59" $_.Path
    $h = (Get-FileHash $p -Algorithm SHA256).Hash
    [pscustomobject]@{ Path = $_.Path; Match = ($h -eq $_.SHA256) }
  }
```

A mismatch means a different build of that mod. That is fine if you know why; it is not fine if you expected the exact build.

## Log timestamps

The reference session started at **2026-12-03 21:24:48** and was still running at the snapshot. Logs from that session are the evidence for:

- `SISCO.prev.log` budget 4000 → 800 MB and car 200 → 40 MB
- `ScriptHookDotNet.log` 15 scripts and the `NetHook.Tick` access violations
- `ProjectThunderCE.log` 1.9 loaded
- `OnyxOak.ExtraNightShadows.log` startup failure
- `DLSS-IV.log` FSR 4 Quality 1707×960 → 2560×1440

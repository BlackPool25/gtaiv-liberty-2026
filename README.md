# Liberty 2026 — GTA IV 1.2.0.59

A fully documented, reproducible modded build of **Grand Theft Auto IV: The Complete Edition** (Steam, **1.2.0.59**) for a 1440p / high-refresh AMD system.

The goal is a **vanilla-faithful Liberty City** with modern presentation, modern gunplay and UI, stable streaming, and a **grip-first driving model** — not a total conversion.

| | |
|---|---|
| **Snapshot** | 2026-12-04 14:33 (dealership disabled after a crash; personal vehicle still active) |
| **Game** | GTA IV: The Complete Edition 1.2.0.59 (Steam), 32-bit LAA, 4 GB address space |
| **Base pack** | Liberty Drag-and-Drop — *Faithful Complete Edition* (23.11.2026 hotfix) |
| **Hardware** | Ryzen 5 7600 · Radeon RX 7900 GRE 16 GB · 32 GB RAM · 2560×1440 @ 170 Hz |
| **Renderer** | DXVK 3.1.1 → DLSS-IV 1.1.1 → AMD FSR 4 (Quality) |
| **Driving** | Custom handling **V9** for cars and bikes (this repo) |

> This repo contains **no game files and no mod binaries**. It contains the list, order, paths, configs, generator scripts and verification steps needed to rebuild the same install from public sources.

---

## What is in this build

| Layer | What it does |
|---|---|
| **Foundation** | FusionFix 5.1.2, Ultimate ASI Loader, ScriptHookDotNet 1.7.1.8, IV-SDK .NET |
| **Streaming** | SISCO 1.0.8 raises the 4 GB address-space budget and audio slots |
| **Upscaling** | DLSS-IV 1.1.1 + DXVK 3.1.1, FSR 4 Quality, 1707×960 → 2560×1440 |
| **Visuals** | Solitude 3 timecycle, VolumetricLights 2.00, IVLodLights, Fusion Rain Droplets |
| **Weather** | Project Thunder CE 1.9 (toned down), Radio Restoration |
| **UI / weapons** | Gunplay 1.4 (wheel, reticles, Focus), Liberty Loadout 0.21 (radio wheel), iFruit Phone 1.2.3, HD Weapons Pack 1.0.0, Speedometer, FPS counter |
| **Personal vehicles** | IV.EFLC_PersonalVehicle 1.1.0.3 (own/persist) + IV Car Dealers 1.1.0 (buy/sell, **disabled** — it crashes) |
| **Gameplay** | Dynamic Scenarios, ChopShop, Stop Right There, Greet/Taunt/Rob, LootDrop, Proper Cover & Drive-By, MoveImprove, LocalDentIV, Weapon Recoil |
| **World** | Liberty Drag-and-Drop texture/map archive: characters, roads, glass, vegetation, graffiti, interiors, pedestrians, city plates, HD map |
| **Vehicles** | Vanilla models only + texture-only vehicle pack (`5a Vehicle Mods`, ~50 MB) + custom handling V8 |

---

## Quick start

1. **Clean game.** Install GTA IV: The Complete Edition 1.2.0.59 from Steam. Launch it once, set the language, quit. Keep a copy of the clean folder.
2. **Base archive.** Install *Liberty Drag-and-Drop — Faithful Complete Edition* (23.11.2026 hotfix) over the clean folder. Do not add other packs on top of it yet.
3. **Overlay mods.** Install the additions in [docs/01-install-order.md](docs/01-install-order.md), in that exact order.
4. **Configs.** Copy the files from [`configs/`](configs/) to the paths listed in [`configs/README.md`](configs/README.md).
5. **Driving.** Run [`scripts/handling-v9.ps1`](scripts/handling-v9.ps1) to generate handling V9 for the base game, TLAD and TBoGT (cars **and** bikes).
6. **Verify.** Run [`scripts/verify-install.ps1`](scripts/verify-install.ps1), then boot and check the log lines in [docs/10-verification.md](docs/10-verification.md).
7. **In-game settings.** Apply the display/graphics settings in [docs/03-graphics.md](docs/03-graphics.md).

---

## Five rules that keep this install stable

1. **SISCO owns the streaming budget.** FusionFix `VehicleBudget` and `PedBudget` must stay **0**. SISCO starts at 4000 MB and brakes itself down under pressure — it has been observed dropping the car budget to **~40–112 MB** in a long session.
2. **No car model packs.** GCU (191.7 MB) and GTAMEN00 (223.5 MB / 121.8 MB curated) both crash at `GTAIV.exe+0x679651` during the world build. Vanilla models + texture-only `5a Vehicle Mods` is the working path.
3. **Never install Animated Weapons 3.0 / `WeaponAnimations.asi`.** It replaces `animgrp.dat`, re-orders animation groups and crashes in `CAnimManager::GetAnimAssociation` (`GTAIV.exe+0x86F613`).
4. **Exactly one DXVK.** DLSS-IV ships `vulkan.dll` (DXVK 3.1.1). Do not add another `d3d9.dll`/`dxgi.dll`/DXVK build.
5. **Do not run `texfury` on GTA IV RSC5 WTDs.** Its output is rejected by the game (black screen / crash at load) even when the archive "verifies".

---

## Actually running vs installed-but-off

This is the part most mod lists get wrong. These are the **live** states from the running session and its logs:

| Component | State | Why |
|---|---|---|
| Gunplay 1.4 items wheel | **ON** | `WheelKey = 117` (F6), `PadWheel = 0x0080` (R3); `ScanPeds` patched 2026-12-04 |
| IV Car Dealers | **DISABLED** | `IVCarDealers.asi.off` — crashes `0xC0000005` at `+0x21C3` |
| Personal vehicle | **ON** | `scripts\IV.EFLC_PersonalVehicle.net.dll`; press **P** |
| Bike engine sounds | **ON** | `1000_racebike` and `600_streetbike` replaced in `streamed_vehicles.rpf` |
| Liberty Loadout weapon wheel | **ON** | `EnableWeaponWheel TRUE`, `Theme Modern`, `WeaponIcons Color` — Tab/LB |
| Liberty Loadout radio wheel | **ON** | `EnableRadioWheel TRUE` — Tab in a car |
| VI HUD C# scripts (`VIHud`, `VIMinimap.cs`, `VIBank`, …) | **OFF** (`.cs.off`) | `VIMinimap.asi` is still active; the script layer is disabled |
| Liberty's Shadows 2.1 | **FAILS TO START** | `STARTUP_FAILURE … fusionfix_integration_submit_relay_unrecognized` |
| ReShade + TrueEnhanced presets | **INSTALLED, NOT ACTIVE** | no ReShade entries in `GTAIV_d3d9.log`; `ReShade.log` empty |
| RealityFX / RealityIV | **INSTALLED, DISABLED** | `RealityFX.addon32.off`, loader `DisableGraphicsHook=1` |
| Modern Dynamic Camera | **INSTALLED, DISABLED** | `ModernDynamicCamera.ini`: `EnableMod=false` |
| First Person Cutscene | **DISABLED** | `.asi.off` |
| Console Select Menu | **DISABLED** | `.asi.off` |
| Animated Weapons 3.0 | **DISABLED** | known crash; `.asi.off` |

Details and evidence: [docs/09-known-issues.md](docs/09-known-issues.md).

---

## Repository layout

```
.
├── README.md
├── docs/
│   ├── 00-requirements.md        clean install, runtimes, hardware
│   ├── 01-install-order.md       step-by-step rebuild
│   ├── 02-mod-catalog.md         every mod: version, path, source, status
│   ├── 03-graphics.md            DXVK/DLSS/FusionFix/Solitude/lighting
│   ├── 04-driving.md             handling V9 for cars and bikes
│   ├── 05-audio-weather.md       thunder, rain, radio, bike sounds
│   ├── 06-ui-weapons.md          Gunplay/Liberty Loadout/iFruit/HUD
│   ├── 07-gameplay-scripts.md    world & interaction scripts
│   ├── 08-world-textures.md      update/ packs and memory
│   ├── 09-known-issues.md        crashes, dead mods, config drift
│   ├── 10-verification.md        log lines and boot checklist
│   ├── 11-tuning-cheatsheet.md   where to change what
│   ├── 12-wiring.md              dependency and conflict map
│   ├── 13-personal-vehicles.md   buying, owning, dealerships, garages
│   └── 14-bikes.md               bike handling V9 + engine sounds
├── configs/                      reference copies, path-mapped
├── scripts/
│   ├── handling-v8.ps1           previous car handling (history)
│   ├── handling-v9.ps1           current car + bike generator
│   └── verify-install.ps1        file/config/log checks
└── reference/
    ├── file-manifest.csv         SHA-256 of active plugins/scripts
    ├── mod-versions.md           version evidence
    ├── disabled-mods.md          what is parked and why
    └── build-notes/              original session notes
```

---

## Legal

- GTA IV and its assets belong to Rockstar Games / Take-Two. No game data is distributed here.
- Each mod remains the property of its author and is governed by its own licence. See [CREDITS.md](CREDITS.md).
- The original text in this repo is licensed **CC BY-NC-SA 4.0**; the PowerShell scripts are **MIT**.
- Config files are reference copies of files authored by the mod authors; keep their original licences.

---

## Status

This is a **living snapshot**. The machine it documents is still being played and tuned. If you rebuild it, start with the base archive and the overlay order; the configs in `configs/` are the values that were live on 2026-12-04.

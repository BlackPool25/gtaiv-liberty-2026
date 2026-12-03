# 03 — Graphics and rendering

## Pipeline

```
GTAIV.exe (D3D9, 32-bit)
  └─ d3d9.dll                  DXVK 3.1.1 front-end
       └─ vulkan.dll           DXVK backend, shipped by DLSS-IV
            └─ DLSS-IV.asi      FSR 4 upscale + HDR
                 └─ 1707×960 render → 2560×1440 output
```

`d3d9.cfg` selects Vulkan:

```
[MAIN]
API=1
```

Keep exactly **one** `vulkan.dll` and one `d3d9.dll`. DLSS-IV's `vulkan.dll` replaces FusionFix's copy; that is intentional.

---

## DLSS-IV 1.1.1

Live values (`plugins\DLSS-IV.cfg`):

| Key | Value | Meaning |
|---|---|---|
| `upscaler` | `1` | FSR (AMD / any vendor) |
| `fsr_version` | `4` | FSR 4 |
| `preset` | `11` | FSR 4 preset |
| `quality` | `1` | Quality |
| `sharpness` | `0.2` | mild sharpening |
| `hdr` | `0` | HDR off |
| `responsiveness` | `4` | queue mode; same-frame upscale where free |
| `threaded` | `1` | threaded |
| `rename_sdr` | `0` | keep SDR naming |
| `fg` | `0` | frame generation off |

Render scale: **1707×960 → 2560×1440**.

If you are on an RTX card, `upscaler=0` uses DLSS, but requires `DLSSIV\nvngx_dlss.dll` (optional file on the mod page). Without it, DLSS-IV falls back to FSR.

---

## DXVK 3.1.1

`dxvk.conf`:

```ini
d3d9.maxFrameLatency = 1
d3d9.presentInterval = 1
dxvk.enableGraphicsPipelineLibrary = True
dxvk.numCompilerThreads = 6
```

- `maxFrameLatency = 1` keeps input latency low.
- `presentInterval = 1` is **vsync on**. The build note says "VSync off"; the live file has it on. With FusionFix's 97 fps cap inside a 170 Hz VRR window, this is stable. If you want uncapped/vsync-off, set `0` and retest.
- `numCompilerThreads = 6` suits the 6-core Ryzen 5 7600.
- FusionFix owns the frame cap; do **not** set `d3d9.maxFrameRate` here.

---

## FusionFix 5.1.2

Two files matter:

- `plugins\GTAIV.EFLC.FusionFix.ini` — advanced options (read at start).
- `plugins\GTAIV.EFLC.FusionFix.cfg` — the in-game menu's settings.

### Live `.ini` values that matter

| Section / key | Value | Why |
|---|---|---|
| `FrameLimitType` | `2` | accurate sleep-yield limiter |
| `FpsLimit` | `97` | ~100 fps inside 170 Hz VRR; use 60 for the two endgame helicopter missions |
| `LoadingFpsLimit` | `30` | avoids the loading freeze |
| `UnlockFramerateDuringLoadscreens` | `1` | faster loads |
| `HighResolutionShadows` | `1` | doubles shadow map resolution (GPU heavy) |
| `ForceShadowFilter` | `2` | high-quality shadow filter |
| `ExtraDynamicShadows` | `2` | restores missing shadows |
| `SunShaftsDensity` | `0.9` | Solitude 3 value |
| `SunShaftsDecay` | `0.95` | **should be `0.86` for Solitude 3** — see drift below |
| `VolFogFarClip` | `6000.0` | volumetric fog reach |
| `AmbientOcclusion*` | samples 9, intensity 0.4, radius 1.125 | SSAO |
| `VehicleBudget` | `0` | **must stay 0** (SISCO owns it) |
| `PedBudget` | `0` | **must stay 0** |
| `ExtendedLimits` | `0` | avoid duplicate limit raising |
| `EpisodicVehicles/Weapons` | `0` | keep episodes separate |

### Live `.cfg` values

| Key | Value |
|---|---|
| `ScreenFilter` | `1` |
| `ConsoleGamma` | `0` |
| `MotionBlur` | `1` |
| `DepthOfField` | `1` |
| `Bloom` | `1` |
| `ToneMapping` | `1` |
| `AmbientOcclusion` | `1` |
| `VolumetricFog` | `1` |
| `SunShafts` | `1` |
| `DistantLights` | `1` |
| `Definition` | `1` |
| `Antialiasing` | `0` (DLSS-IV handles AA) |
| `FieldOfView` | `-1` (game default) |
| `CenteredVehCam` / `CenteredFootCam` | `1` |
| `FpsLimitPreset` | `7` |

### Config drift to check

The old build notes and the live files disagree. These are the live values as of the snapshot; verify visually before copying them blindly.

| Setting | Build note | Live file | Effect |
|---|---|---|---|
| `ScreenFilter` | `5` (Solitude) | **`1`** | wrong filter can wash out Solitude's grading |
| `SunShaftsDecay` | `0.86` | **`0.95`** | sun shafts longer/brighter |
| `ConsoleGamma` | Xbox 360 | **`0`** | gamma curve |
| `MotionBlur` | `0` | **`1`** | camera blur on |
| `d3d9.presentInterval` | VSync off | **`1`** | vsync on |

If the image looks washed out or the sky is blown, set `ScreenFilter=5` and `SunShaftsDecay=0.86` first. Those are the two Solitude-specific values.

---

## Solitude 3 timecycle

Source: <https://www.nexusmods.com/gta4/mods/417>

Installed data:

- `update\common\data\timecyc.dat`, `timecycext.dat`, `timecyclemodifiers*.dat`, `visualSettings.dat`
- `update\pc\data\timecyc.dat`, `timecycext.dat`, `timecyclemodifiers*.dat`
- TLAD and TBoGT equivalents
- `update\pc\textures\coronas.wtd`, `stipple.wtd`
- `update\common\data\frontend_menus.xml`

Do not mix another timecycle on top. Solitude expects:

- Console Gamma: on
- Bloom: on
- Distant Lights: Project2DFX
- Screen Filter: Solitude (`ScreenFilter=5`)
- Volumetric Fog: on
- Sun Shafts: on
- Extended Sunlight Reach: on
- Tone Mapping: on
- `SunShaftsDensity = 0.9`, `SunShaftsDecay = 0.86`

---

## Volumetric lights

`plugins\VolumetricLights.ini` enables every weather:

| Weather | Volume intensity | Volume scale |
|---|---|---|
| ExtraSunny | 1.0 | 0.26 |
| Sunny | 1.07 | 0.26 |
| SunnyWindy | 1.07 | 0.26 |
| Cloudy | 0.7 | 0.31 |
| Rain | 0.7 | 0.35 |
| Drizzle | 0.75 | 0.30 |
| Foggy | 1.0 | 0.35 |
| Lightning | 0.85 | 0.33 |

Point-light intensity is ~0.9–1.07 with scale 0.10–0.16. Headlight corona size 0.48.

---

## Distant lights and rain

`plugins\IVLodLights.cfg`:

```ini
RenderLodLights = 1
CoronaRadiusMultiplier = 1.0
CoronaAlphaMultiplier = 1.0
SlightlyIncreaseRadiusWithDistance = 1
DrawDistance = 0.0
DisableDefaultLodLights = 1
```

`plugins\GTAIV.FusionRainDroplets.cfg`:

```ini
Enabled = 1
MinSize = 2
MaxSize = 4
MaxDrops = 1500
MaxMovingDrops = 1500
EnableGravity = 1
Refractions = 1
SpeedAdjuster = 1
MoveStep = 0.4
DropBlur = 0
FixedPlacement = 0
BloodDrops = 0
ForceRain = 0
```

---

## ReShade / RealityFX / Liberty's Shadows

These are installed but **not producing an image** in the current boot:

| Component | Evidence | What to do |
|---|---|---|
| ReShade | no ReShade lines in `GTAIV_d3d9.log`; `ReShade.log` is 0 bytes | leave off, or install ReShade as a Vulkan layer deliberately |
| RealityFX | `RealityFX.addon32.off` | leave off |
| RealityIV | `RealityIV_Loader.ini`: `DisableGraphicsHook=1` | leave off |
| Liberty's Shadows | `STARTUP_FAILURE … fusionfix_integration_submit_relay_unrecognized` | remove the ASI or wait for a build that matches FusionFix 5.1.2 |

The presets (`TrueEnhanced-Vibrant.ini`, `GTAIV-Clean.ini`) are retained in `configs/root/` for future use.

---

## In-game settings

From the build's boot test and the last SISCO session log:

| Setting | Value |
|---|---|
| Resolution | 2560×1440 @ 170 Hz |
| Windowed / borderless | on / on |
| Pause on focus loss | off |
| Texture quality | High |
| Reflection | Very High |
| Water | Very High |
| Shadows | Very High |
| Night shadows | Very High |
| View distance | **49** (live log; boot note said 45) |
| Detail distance | **49** (boot note said 35) |
| Vehicle density | **44** (boot note said 100) |
| Definition | on |
| Anti-aliasing | off |
| Volumetric fog / sun shafts / extended sunlight / tone mapping / AO | on |
| Shadow filter | CHSS |
| Distant lights | Project2DFX |
| Extra night shadows | Lampposts + Headlights (limited by Liberty's Shadows failure) |
| Console gamma | Xbox 360 (note) / `0` (live cfg) |
| Screen filter | Solitude (note) / `1` (live cfg) |
| VSync | off (note) / `1` (live DXVK) |
| FPS limiter | 97 |

Vehicle density at 44 rather than 100 is deliberate: it keeps the 4 GB address space from collapsing in traffic. Raise it only if you accept SISCO braking the car budget harder.

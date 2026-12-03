GTA IV 1.2.0.59 - "Liberty 2026" build
=====================================

Base: clean Steam install 1.2.0.59 (GTAIV.exe 28,225,536 bytes, FileVersion 1.2.0.59)
Pack: Gillian's Liberty Drag-and-Drop - Faithful Complete Edition
      SHA512 08229e7a...b7f5d8 (23.11.2026 hotfix, hash matches the guide)
Path: D:\Games\GTAIV-1.2.0.59
Downloads: kept outside the game folder (see the guide's archive page)
Plan: build notes in this folder

Already applied:
- Pack extracted over the clean game (28.1 GB total, 6,176 files)
- FusionFix .asi + d3d9.dll updated 5.1.1 -> 5.1.2 (official GitHub build)
- FusionFix.ini: FpsLimit 97, ExtraInfo 1, ForceShadowFilter 2,
  DisplayMemoryStats 1, ReflectionMSAAQuality 2, SunShaftsDecay 0.86
- DLSS-IV.cfg: FSR4, Quality, sharpness 0.2, rename_sdr 0
- dxvk.conf written (DXVK 3.1.1, GPL on, 6 compiler threads)
- commandline.txt written (-norestrictions -nomemrestrict)
- Vanilla backups: _BUILD\vanilla-backup\ (gtxd.img, anim.img, maps\, resident.rpf)
- Original pack backups: _BUILD\backup-original-pack\
- Core installed: SHDN 1.7.1.8, Gunplay 1.4, VI HUD 1.0.3, iFruit 1.2.3
- Solitude 3 1.1.5 + VolumetricLights 2.00 installed
  (ScreenFilter=5, SunShaftsDecay=0.86, CenteredVehCam=1, MotionBlur=0)
- Liberty's Shadows 2.1 installed, preset Medium
- Project Thunder CE 1.9 installed (optional vanilla-thunder removal skipped)
- Custom Handling V3 installed (common + TLAD + TBoGT)
- VI HUD fuel/bank/police/witnesses off; Gunplay wheel/items/shoulder on
- Snapshot: _BUILD\snapshots\gate1-core-visual\
- Boot test: _BUILD\BOOT-TEST-1.md

ALREADY DOWNLOADED (validated, kept outside the game folder):
  Core:
  - FusionFix 5.1.2, DLSS-IV 1.1.1, SISCO 1.0.8, SHDN 1.7.1.8
  - Gunplay 1.4, VI HUD 1.0.3, iFruit 1.2.3
  - Solitude 3 1.1.5 (bundles VolumetricLights 2.00)
  - Custom Handling V3
  Visuals:
  - Liberty's Shadows 2.1, Project Thunder CE 1.9
  - HQVT GTXD 1.3 + HQVT LITE EAST 1.31 (JERSEY/MANHAT still missing)
  Animation:
  - Full Facial, Marvelous Euphoria, Enhanced Fighting v2.0
  - Animated Weapons 3.0 manual + Fusion Overloader + WeaponAnimations.asi 3.0.2
  - Improved Animations Pack, Steering Animations for First Person
  Interaction:
  - Greet - Taunt - Rob, Stop Right There
  City:
  - Project Birds 1.02, LTA Subway 1.2, HQ Pigeons, Statue LOD
  Driving:
  - Custom Handling V3, LocalDentIV 1.2.3, First-Person Overhaul 1.2
  Audio:
  - Pineapple Gun Sounds 3.1, Real Recoil 1.2
  QoL:
  - Relaxed Friendships 0.0.7 Potential Grim/Gillian Compat (correct edition)
  Optional / not selected:
  - RealityIV 1.2.2, Natural Light ReShade 1.2, RWS 715 alternative
  - FunGt Speedometer skin (WRONG: 2009 SpeedoIV skin, not .59)

STILL TO DOWNLOAD:
  - HQVT LITE JERSEY / MANHAT        Nexus 923
  - 2x Upscaled Vanilla Roads 2.1.3   Nexus 1463
  - Working Speedometer 2026          libertycity 243203 (click Download on the page)

NOTE: the 7.55 GB HQVT FULL partial was canceled and deleted (LITE path kept).
EAST LITE is stored; only JERSEY + MANHAT remain.

Visual path locked: A (DLSS-IV + Solitude + Liberty's Shadows Medium
+ HQVT LITE + 2x Roads; no RealityIV).

Logs after each boot: plugins\GTAIV_d3d9.log, plugins\SISCO.log,
DLSS-IV.log, ScriptHookDotNet.log, plugins\OnyxOak.ExtraNightShadows.log
(when Liberty's Shadows is in), Event Viewer -> GTAIV.exe.

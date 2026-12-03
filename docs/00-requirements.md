# 00 — Requirements

## Game

| Item | Value |
|---|---|
| Title | Grand Theft Auto IV: The Complete Edition |
| Store | Steam |
| Version | **1.2.0.59** (the Complete Edition build) |
| Executable | `GTAIV.exe`, 28,225,536 bytes, FileVersion `1.2.0.59` |
| Architecture | 32-bit, Large Address Aware, **4 GB address space** |
| Episodes | The Lost and Damned + The Ballad of Gay Tony included |

> This build is for **1.2.0.59 only**. The mod set (SISCO, FusionFix 5.1.2, DLSS-IV, Project Thunder CE) is CE-specific. Do not use a 1.0.7.0/1.0.8.0 downgrade with these exact files.

A **clean** install is required. The Liberty Drag-and-Drop archive must be applied to an unmodded folder; stacking it on an existing modded install produces duplicate ASIs and mixed data files.

## Hardware (the reference machine)

| Part | Model |
|---|---|
| CPU | AMD Ryzen 5 7600 |
| GPU | AMD Radeon RX 7900 GRE, 16 GB |
| RAM | 32 GB |
| Display | 2560×1440 @ 170 Hz, VRR |
| Storage | SSD |

Minimum for a comparable experience: 8 GB VRAM, 16 GB RAM, a Vulkan-capable GPU. The build targets 1440p with FSR 4 Quality; 1080p works with the same configs.

## Software

- Windows 10/11 64-bit
- **Visual C++ Redistributable 2015–2022 (x86)** — required by the ASIs and ScriptHook
- **.NET Framework 4.8** — required by ScriptHookDotNet / IV-SDK .NET scripts
- Current AMD/NVIDIA Vulkan driver
- PowerShell 5.1 (built into Windows) for the install scripts
- 7-Zip (or equivalent) for the archives

Optional but useful:

- **OpenIV** — inspect `update/` IMGs and `images.txt`
- **openrage** — verify IMG archives (`openrage verify <file>`)
- **fastman92 IMG Console 32-bit** — build/verify IMG v3 archives
- **HxD** or any hex editor — inspect binary configs

## Disk and memory

| Item | Value |
|---|---|
| Game + base archive | ~28.1 GB, ~6,176 files (as installed) |
| Free space to keep | 40 GB (archives + backups) |
| Page file | System managed, ≥16 GB recommended |
| Address space | 4 GB hard ceiling; SISCO manages it |

The 4 GB ceiling is the single most important constraint. Everything in [09-known-issues.md](09-known-issues.md) about car packs, texture budgets and long-session crashes comes back to it.

## Steam launch options

**None are required.** The running process has an empty command line:

```
"D:\Games\GTAIV-1.2.0.59\GTAIV.exe"
```

SISCO reports that it set `-managed` and `-availablevidmem 15556` itself from the detected card budget. Do **not** add a `commandline.txt` with duplicate memory flags unless you are deliberately overriding SISCO.

## Before you start

1. Launch the clean game once, set language and resolution, quit.
2. Copy the whole clean folder somewhere safe (`GTAIV-clean-backup`). This is your rollback.
3. Add a Windows Defender exclusion for the game folder. ASI loaders and script hooks are frequently flagged, and real-time scanning adds stutter during shader compilation.
4. Confirm the executable version before installing anything:

```powershell
(Get-Item "D:\Games\GTAIV-1.2.0.59\GTAIV.exe").VersionInfo.FileVersion
# 1.2.0.59
```

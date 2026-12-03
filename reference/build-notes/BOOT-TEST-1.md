# Boot test 1 — core + modern lighting

**Game:** `D:\Games\GTAIV-1.2.0.59`
**Installed in this gate:** SHDN 1.7.1.8 · Gunplay 1.4 · VI HUD 1.0.3 · iFruit 1.2.3 · Solitude 3 1.1.5 (+ VolumetricLights 2.00) · Liberty's Shadows 2.1 (Medium) · Project Thunder CE 1.9 · Custom Handling V3.
**Snapshot if we need to roll back:** `_BUILD\snapshots\gate1-core-visual\`

---

## 1. Launch

Run `D:\Games\GTAIV-1.2.0.59\PlayGTAIV.exe` or `GTAIV.exe`.

If it opens a launcher/social club, let it. Do not enable "Check for FusionFix updates".

## 2. First settings

- Graphics API: **Vulkan** (already `d3d9.cfg API=1`)
- Resolution: **2560×1440 @ 170 Hz**
- Windowed: **On** · Borderless: **On**
- Pause on focus loss: **Off**
- Texture Quality: **High**
- Reflection: **Very High**
- Water: **Very High**
- Shadows: **Very High**
- Night Shadows: **Very High**
- View Distance: **45**
- Detail Distance: **35**
- Vehicle Density: **100**
- Definition: **On**
- Anti-aliasing: **Off**
- Volumetric Fog / Sun Shafts / Extended Sunlight / Tone Mapping / AO: **On**
- Shadow Filter: **CHSS**
- Distant Lights: **Project2DFX**
- Extra Night Shadows: **Lampposts and Headlights**
- Console Gamma: **Xbox 360**
- Screen Filter: should be **Solitude** (cfg is already `ScreenFilter=5`)
- VSync: **Off**
- FPS Limiter: **Custom** (97)

## 3. What to test (5–10 minutes)

1. **New game** starts, no freeze on the loading screen.
2. **Gunplay:** aim RMB, Caps Lock Focus, hold Tab wheel, Q items, E shoulder, tap Tab holster.
3. **VI HUD:** 3D minimap bottom-left, wanted stars, weapon/ammo top-right, radio card.
4. **iFruit:** phone opens; Maps sets a GPS route; Camera saves a photo.
5. **Solitude:** look at noon, dusk, night; check fog, sky, reflections, interiors.
6. **Liberty's Shadows:** at night, drive under streetlights and behind traffic; check headlight/streetlight shadows. If too heavy, tell me and we drop to Low.
7. **Project Thunder:** Ctrl+F7 → start a thunderstorm → watch lightning/thunder; then return to normal weather before saving.
8. **Handling:** one sedan, one sports car, one bike; braking and turn-in.
9. **Save and reload** once.

## 4. Logs to check

| File | Healthy sign |
|---|---|
| `plugins\GTAIV_d3d9.log` | DXVK 3.1.1, RX 7900 GRE, no repeated `err:` |
| `DLSS-IV.log` | FSR 4 active, 2560×1440, FusionFix version |
| `plugins\SISCO.log` | 1.2.0.59, card budget, `-availablevidmem` set |
| `ScriptHookDotNet.log` | hook loaded, Gunplay/VI/iFruit scripts listed |
| `plugins\OnyxOak.ExtraNightShadows.log` | no compatibility refusal |
| `plugins\ProjectThunderCE.log` | no error |
| `GTAIV.EFLC.FusionFix.log` | no repeated errors |

## 5. Known first-boot behaviour

- First 1–2 minutes: shader compilation stutter is normal. It should settle.
- iFruit on the non-RTX path draws the phone a little smaller in the lower screen — known.
- Solitude replaces the frontend menu file; the menu may look different from the pack's Chromatic menu. That is expected.
- Liberty's Shadows Medium is active; shadows can still pop/switch in dense night traffic. That is the mod's known limit.
- The two endgame helicopter missions still need a 60 fps cap later.

## 6. If it fails

- **No launch / black screen:** delete `d3d9.cfg`, restore `plugins\DLSS-IV.cfg` from `_BUILD\backup-original-pack\DLSS-IV.cfg`, and check `DLSS-IV-DID-NOT-START.txt` if present.
- **Crash before menu:** rename `plugins\OnyxOak.ExtraNightShadows.asi` to `.off`, then `plugins\ProjectThunderCE.asi` to `.off`, then `plugins\VolumetricLights.asi` to `.off` — one at a time — to isolate.
- **Scripts don't load:** check `ScriptHookDotNet.log`; if Gunplay's HUD is missing, delete `scripts\*.log` and confirm only one `ScriptHookDotNet.asi`.
- **Freeze after 15+ min:** check `SISCO.log` for the address-space brake; reduce Vehicle Density/View Distance and tell me.

## 7. Report back

Tell me:
- Did it reach the main menu and start a new game? (yes/no)
- FPS in traffic / at night / in rain.
- Any crash, freeze, missing HUD element, or visual glitch.
- Whether Liberty's Shadows Medium feels acceptable or too heavy.

Then I install the next gate: Full Facial, Marvelous Euphoria, Enhanced Fighting, Greet/Stop, Real Recoil, LocalDent, First Person, Project Birds, LTA Subway, Pigeons/Statue.

# 13 — Personal vehicles: buying and owning

**Current state (2026-12-04): the dealership is disabled.** `IVCarDealers.asi` crashed `GTAIV.exe` three times with `0xC0000005` at `IVCarDealers.asi+0x21C3` (Windows Application Error, 13:09 / 13:54 / 14:18). It is renamed `IVCarDealers.asi.off`. The personal-vehicle script remains active, so you can still steal a car and press **P**; buying/selling is offline until a stable dealer mod is installed.

The build was designed around two small mods:

| Mod | Version | Role | Files |
|---|---|---|---|
| **IV Car Dealers** | 1.1.0 | buy and sell at the in-game dealerships — **disabled** | `IVCarDealers.asi.off`, `car_dealers\` |
| **IV.EFLC_PersonalVehicle** | 1.1.0.3 | mark one car per protagonist as personal; it persists | `scripts\IV.EFLC_PersonalVehicle.net.dll`, `.ini` |

The personal-vehicle script is public and explicitly states it was tested with **ScriptHookDotNet 1.7.1.8**, which is the version in this build.

---

## Crash — IV Car Dealers 1.1.0

Windows Application Error:

```
Faulting application name: GTAIV.exe, version: 1.2.0.59
Faulting module name: IVCarDealers.asi, version: 0.0.0.0
Exception code: 0xc0000005
Fault offset: 0x000021c3
```

It happened at 13:09, 13:54 and 14:18 on 2026-12-04, after the mod was installed. The ASI is now `.off`.

`car_dealers\dealers.conf` has `show_icons = false` for any future re-test. If you want to try it again, rename the ASI back, keep icons off, and test near one showroom only. If it faults at `+0x21C3` again, it is the mod, not the config.

**Stable alternatives, not installed:**

- **Scottyus1 Liberty City Dealerships & Garages 1.6** — <https://www.nexusmods.com/gta4/mods/1431> (Nexus login; 41 KB; CE-tested).
- **GTAMEN00 Ultimate Vehicle Script 1.5** — <https://www.gtainside.com/gta4/mods/script-mods-e-g-lua-and-asi/223377-gtamen00-ultimate-vehicle-script> (public; enable only Dealers + Registration/Garages).
- **Dealerships - Purchase a Personal Vehicle** — <https://www.nexusmods.com/gta4/mods/1573> (Nexus login; simpler).

---

## Buying and selling — IV Car Dealers (currently disabled)

Source: <https://www.gtainside.com/en/gta4/mods/200014-iv-car-dealers>

It activates the existing showrooms instead of spawning a parallel car economy. The dealer uses the cars the game already places there; there is no model pack, no custom catalogue and no extra IMG.

### Controls

| Action | Input |
|---|---|
| Start buying (on foot, inside a showroom) | **E** |
| Buy the car you are standing next to | **Shift + E** |
| Bargain | **Backspace** |
| Start selling (drive into the showroom) | **E** |
| Confirm sale | **Shift + E** |
| Leave / cancel | walk out of the area |

### Showrooms

| Dealership | Borough |
|---|---|
| AutoErotiCar | Alderney |
| Westdyke Autos | Alderney |
| Grotti | Algonquin |
| Big Paulie Budget Autos | Alderney |
| Sales & Parts | Bohan |
| Auto Merchant | Bohan |

The mod ships a map image (`car-dealers-map.jpeg` in the archive). Icons are enabled in the config.

### Config — `car_dealers\dealers.conf`

```ini
price_rate_buy = 1.0
price_rate_sell = 0.7
show_icons = true
```

- Buy at the car's in-game `monetary value`.
- Sell at 70 % (so buying and reselling is not free money).
- Icons on the map.
- `car_dealers\dealers.csv` holds the dealership coordinates; do not edit unless you move a showroom.

### Known behaviour

- Buying a car inside a showroom briefly gives a wanted star; the mod clears it. Stay in the showroom until you enter the car.
- Big Paulie and Sales & Parts have limited stock/hours in the base game. If a lot is empty, come back later or use another showroom.
- Selling evaluates condition and dirt; a clean, undamaged car is worth more.

---

## Owning — IV.EFLC_PersonalVehicle

Source: <https://www.gtainside.com/gta4/mods/script-mods-e-g-lua-and-asi/211016-iv-eflc-personalvehicle>

One personal vehicle **per protagonist** (Niko, Johnny, Luis), with its own key, blip name and colour.

### Controls

**P** — mark / unmark the vehicle you are in.

### What is saved

- model
- position (X, Y, Z, heading)
- primary / secondary / specular / feature colours
- dirt level
- body health
- petrol-tank health
- extras

It respawns at the saved position when you reload a save, and it is not deleted during missions.

### Config — `scripts\IV.EFLC_PersonalVehicle.ini`

```ini
[Settings.GTAIV]
Key=P
BlipName=Niko's Vehicle
BlipColor=Yellow

[Settings.TLAD]
Key=P
BlipName=Johnny's Vehicle
BlipColor=DarkRed

[Settings.TBOGT]
Key=P
BlipName=Luis's Vehicle
BlipColor=Purple
```

Useful changes:

- `Key` accepts a keyboard key name; change if P conflicts with another mod.
- `BlipName` is what the map shows.
- `BlipColor` accepts `White`, `DarkRed`, `DarkGreen`, `Cyan`, `Grey`, `Yellow`, `Orange`, `Purple`, `Green`, `Red`, `LightRed`, `LightOrange`, `DarkTurquoise`, `Turquoise`, `LightYellow`.

### The loop

1. Buy a car at a showroom (**Shift + E**).
2. Drive it out; the wanted star clears.
3. Press **P** to make it personal.
4. It is marked on the map and restored at its last position after a reload.
5. To change cars, press **P** in the new car; the old one is released.

---

## Why this pair, not a big all-in-one

Researched options:

| Option | Version | Dealerships | Garages | Insurance | Persistence | Public download | Risk |
|---|---|---|---|---|---|---|---|
| **IV Car Dealers + PersonalVehicle** | 1.1.0 / 1.1.0.3 | yes | no | no | yes (position, condition) | yes | **dealership crashes — disabled; PersonalVehicle active** |
| Liberty City Dealerships & Garages (Scottyus1) | 1.6 | 6 | 9 purchasable | no | yes | **Nexus login** | low |
| GTAMEN00 Ultimate Vehicle Script | 1.5 | 6 | yes | yes | yes (20 cars) | yes | medium–high (608 KB all-in-one, many modules) |
| Liberty City Vehicle Services | 0.1.0 | yes | yes | yes | yes | Nexus login | high (requires SHVDN 1.7.2.0 fork) |
| LastCar | — | no | no | no | yes (one car) | Nexus login | very low |

The pair was chosen because:

- both are **public** and **CE-tested**;
- the personal-vehicle script was tested on exactly **SHVDN 1.7.1.8**;
- no new ScriptHook host, no model pack, no extra IMG;
- the total footprint is ~250 KB, not 600 KB of AI-written all-in-one;
- the dealership mod is C++ and independent of the .NET script layer.

**Outcome:** the personal-vehicle half works; the dealership half crashes at `IVCarDealers.asi+0x21C3`. It is disabled. Only the personal-vehicle script is active now.

It does **not** add garages or insurance. If you want those, see the upgrade path below.

---

## Upgrade path: Scottyus1's Dealerships & Garages 1.6

The most polished all-in-one is **Liberty City Dealerships and Garages by Scottyus1**, version 1.6:

<https://www.nexusmods.com/gta4/mods/1431>

It is CE-tested, FusionFix-compatible, uses standard ScriptHookDotNet, and adds:

- six dealerships with unique owners
- nine purchasable garages
- buying and selling
- persistent garage storage
- an INI save system

It is **not** installed because Nexus requires a login to download (the archive is only 41 KB). To add it:

1. Download `LibertyCityDealershipByScottyus1` (41 KB) from the Files tab.
2. Extract the two `.net.dll` files into `%GAME%\scripts\`:
   - `LibertyCityGaragesAndDealershipsByScottyus1.net.dll`
   - `LibertyCityDealershipADDONSByScottyus1.net.dll`
3. Remove or disable the **IV Car Dealers** pair to avoid two ownership systems:
   - `IVCarDealers.asi` → `.off`
   - `car_dealers\` → keep as a backup
   - `scripts\IV.EFLC_PersonalVehicle.net.dll` → `.off` (Scottyus1 handles ownership)
4. Launch and visit a dealership; terminals use **Numpad 4/6**, **Enter**, **Backspace/Esc**.

Do **not** run Scottyus1 and IV Car Dealers at the same time — both hook dealership areas and blips.

### GTAMEN00 alternative

If you want fuel + workshops + scrapyards as well, **GTAMEN00 Ultimate Vehicle Script 1.5** is public:

<https://www.gtainside.com/gta4/mods/script-mods-e-g-lua-and-asi/223377-gtamen00-ultimate-vehicle-script>

It is a single 608 KB `.cs` + `.ini` + `blips.wtd`. Enable only the modules you want in `[Modules]`:

```ini
Fuel = false
Dealers = true
Registration = true
Garages = true
Workshop = false
SlimJim = false
Trunk = false
```

It was not installed here because it is a large, new, AI-assisted all-in-one and the build prioritises stability. Keep it as an option, not a default.

---

## Conflicts and safety

- **E / Shift + E** are also used by Proper Cover and Gunplay in combat contexts. The dealership interaction only runs inside a showroom area, so it does not fire during a fight.
- **P** is not used by any other active mod in this build.
- Do not install two personal-vehicle/ownership systems. Pick one.
- The personal vehicle is a normal GTA IV vehicle; it is subject to the handling V9 model and the 4 GB streaming budget.
- If a purchased car disappears, check `ScriptHookDotNet.log` for the personal-vehicle script and confirm the `.net.dll` is in `scripts\`, not `plugins\`.
- IV Car Dealers logs nothing by default; if **E** does nothing, confirm `IVCarDealers.asi` is in the game root and `car_dealers\dealers.csv` exists.

## Files added by this page

```
IVCarDealers.asi.off
car_dealers\dealers.csv
car_dealers\dealers.conf
scripts\IV.EFLC_PersonalVehicle.net.dll
scripts\IV.EFLC_PersonalVehicle.ini
```

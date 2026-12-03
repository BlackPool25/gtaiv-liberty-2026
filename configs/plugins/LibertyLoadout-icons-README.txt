Liberty Loadout - custom weapon icons
=====================================

Set this in your theme (plugins\LibertyLoadout\themes\<theme>.ini):

  WeaponIcons Custom

Then give the wheel icons in one of two ways. You can also mix them.

1. A weapon-icon mod
   Copy the mod's folders into this folder as they are, or just its files:
   weapons.img, weapons_e1.img, weapons_e2.img and hud.wtd. The wheel reads
   the icons straight out of them.
   If the mod is already installed in GTAIV\update (the FusionFix way),
   there is nothing to copy.

2. Your own images
   PNG or DDS files in this folder, named as listed below. A file here
   overrides the same icon from a mod.

Replace as many or as few icons as you like. Any weapon without one uses
the theme's CustomWeaponIconsFallback set (Liberty: OriginalUpscaled, GTAV:
Color, otherwise HD).

The settings menu's WeaponIcons row (F11) offers Custom like the other sets; with
this folder empty, Custom draws the CustomWeaponIconsFallback set. Icons are
read again every time you switch to Custom, so you do not need to restart the
game after adding one.

File names
----------
  fist_icon         Unarmed
  w_bat             Baseball bat
  w_knife           Knife
  w_cue             Pool cue
  w_e1_cue          Pool cue (TLAD)
  w_e1_cuehalf      Broken pool cue
  w_glock           Pistol
  w_eagle           Combat pistol
  w_e1_cz75         Automatic pistol (TLAD)
  w_e2_44amag       .44 pistol (TBoGT)
  w_shotgun         Pump shotgun
  w_pumpshot        Combat shotgun
  w_e1_pumpshot     Combat shotgun (TLAD)
  w_e1_sawnoff      Sawn-off shotgun (TLAD)
  w_e1_sweeper      Assault shotgun (TLAD)
  w_e2_aa12         AA-12, both ammo types (TBoGT)
  w_uzi             Micro SMG
  w_mp5             SMG
  w_e2_uzi          Golden SMG (TBoGT)
  w_e2_p90          P90 (TBoGT)
  w_ak47            Assault rifle
  w_m4              Carbine rifle
  w_e2_m249         M249 (TBoGT)
  w_psg1            Sniper rifle
  w_rifle           Combat sniper
  w_e2_dsr1         Advanced sniper (TBoGT)
  rpg               Rocket launcher
  w_e1_glauncher    Grenade launcher (TLAD)
  w_grenade         Grenade
  w_molotov         Molotov
  w_e1_pipebomb     Pipe bomb (TLAD)
  w_e2_stickybomb   Sticky bomb (TBoGT)
  parachute         Parachute badge (TBoGT; not part of any mod's files)
  flashlight        Flashlight badge (Liberty Loadout's own; not part of
                    any mod's files). Without one, the built-in torch.

These are GTA IV's own HUD texture names, so icons exported with OpenIV
need no renaming. The pump and combat shotgun names look swapped; that is
how the game names them.

Tips
----
- Use a transparent background. Empty margins are trimmed, so the canvas
  size does not matter.
- White or grey icons are tinted with the theme's icon colour; coloured
  icons keep their colours.
- Only a mod's own files work, not the game's original archives, which are
  encrypted.
- Something missing? Look for "[weapon-icons] custom" in
  GTAIV\LibertyLoadout.log. It lists what was found and which weapons fell
  back.

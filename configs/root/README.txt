iFruit Phone v1.2.3 for GTA IV - a modern, fully working phone (iOS 26-inspired redesign of Niko's iFruit)
==========================================================================================================

WHAT IT IS
  The game's phone, completely remade: new lock screen, home screen with widgets, Control Center, and apps that actually work.
  Every vanilla phone function still works (calls, contacts, texts, the organiser, phone numbers), shown in the new design.

  Apps: Maps (real Liberty City map, places, search with keyboard, GPS route on the minimap), Camera (photo mode with selfie,
  photos saved as JPEGs and shown in Photos), Photos, Music (the radio stations with their real logos), Clock (alarms you set yourself,
  stopwatch), Weather (live game weather), Messages, Contacts, Mail, Notes, Calendar, eyefind (web), Settings,
  Quick Save (save anywhere: opens the game's save menu; not during a mission or with a wanted level),
  Editor (the game's Video Editor for your recorded clips; press F2 in game to record),
  Bank (Bank of Liberty: balance, cash, withdraw / deposit and recent activity - needs VI HUD 1.0 or newer,
  www.nexusmods.com/gta4/mods/1798, whose VI Bank holds the account; without it the app says the bank is not available).
  Notifications: when a text arrives, a banner slides up at the bottom of the screen - the phone stays away and you keep
  playing; open Messages when you want to read it.
  Keyboard + mouse and controller (D-pad / A / B / X / Y / LB / RB / right stick) are both supported.

REQUIREMENTS
  - GTA IV The Complete Edition (Steam, 1.2.0.59)
  - FusionFix (provides the "update" folder loading)
  - Ultimate ASI Loader (comes with FusionFix)
  - ScriptHookDotNet (scripts folder, .cs scripts)
  Works on the normal game and with the GTA IV RTX compatibility mod (RTX Remix).

INSTALL
  Copy everything in this folder into your GTA IV folder (the one with GTAIV.exe), keeping the folders:
    iFruitRT.asi                      -> sharper phone screen (phone render target 4x the size)
    scripts\iFruitOS.cs (+ iFruitGal.bin, iFruitStock\)
    update\ModernPhone\IV\ModernPhone.img   (the phone model)
    update\pc\textures\ifruit_*.wtd         (the phone's screens and apps)
    rtx_comp\textures\ifruit_frame.png + rtx_comp\addon_settings\ifruit_phone.toml   (RTX sharp screen, see below)

CONTROLS
  Phone out: Up arrow / D-pad up.   Navigate: arrows / D-pad.   Open: Enter / A.   Back: Backspace / B.
  Maps: hold the arrows or right stick to move the map, Q / E or LB / RB to zoom, Enter / A to pin a place, Go = GPS route,
        type (or Y) to search, X ends the route.
  Camera: mouse / right stick to aim, Up / Down zoom, Left / Right selfie, Enter / A shoot, Back exit.
  Clock alarms: Enter edits the alarm, Up / Down change, Left / Right next field, Enter saves, Back cancels.
  Your photos: <GTA IV folder>\iFruit Photos

RTX USERS: THE SHARP SCREEN
  With path tracing, a 3D phone's screen goes through the denoiser and upscaler and small text gets soft. xoxor4d added a
  2D phone mode to the GTA IV RTX compatibility mod (1.7.4 or newer): the phone screen is drawn sharp on top of the image,
  like the HUD. This mod turns it on with rtx_comp\addon_settings\ifruit_phone.toml (phone_mode = 2) and ships the frame
  texture rtx_comp\textures\ifruit_frame.png. Thanks to xoxor4d for building it into the compatibility mod!
  With an older compatibility mod, the phone is shown as a 3D phone in Niko's hand (fully working, slightly softer text).

KNOWN LIMITS
  - Integrity 2.0 is not in the Music list: the Complete Edition has no way for a script to tune it.
  - Tip (not caused by the phone): if GTA IV crashes when you respawn, put -availablevidmem 8192 in commandline.txt.
  - The vanilla game draws the phone only in the lower part of the screen, so it's a bit smaller there than with RTX.
  - The Photos app shows your 12 newest photos; it can refresh up to 4 times per game session (all photos are always saved).

CHANGES
  1.2.3 - Controllers in any of the four slots work the phone (only the first was read: a pad that Windows,
          Steam Input or DS4Windows put in another slot did nothing). Tested with ScriptHookDotNet 1.7.1.8 and 1.7.1.9.
  1.2.2 - Works with Character Switch (www.nexusmods.com/gta4/mods/1799): holding D-pad Down to switch
          characters no longer opens its picker while the phone is out, and the phone ignores keys while the picker is open.
  1.2.1 - Fixed: after taking photos, minigames (pool, bowling, darts, QUB3D) and other mods could lose their on-screen
          menus. The game has very few texture slots for all scripts together; the phone now gives all of its slots
          back when you put it away, and keeps only one Photos file loaded.
          Fixed: letters and digits could go missing (Clock, Maps, the status bar time) with other script mods installed.
          Sharper, easier to read text everywhere: bigger and bolder small text, darker grey lines on light screens,
          bigger weather widget lines with a soft shadow.
          Sounds: moving around the phone's own screens plays the game's phone key sound again, and alarms ring
          with the game's ringtone until you take the phone out.
          Fixed: loading a save from the pause menu could crash the game (the phone's key handling was left behind
          when the game reloads its scripts). The phone now puts everything back before scripts unload.
          Sharper screen: the phone's screen texture now matches its size on your monitor and every page is
          shrunk with high-quality filtering, so text and icons no longer look jagged or smeared.
          New Bank app (Bank of Liberty): withdraw, deposit, balance and history on the VI HUD 1.0 bank account
          (the same money as the ATMs and VI HUD's money rows). Needs VI HUD 1.0 or newer.
          Video Editor is back on the home screen ("Editor"): it warns you first, then opens the game's own
          Video Editor. Leaving the editor reloads your last save, as in the base game, and the phone works right after.
  1.2 - Quick Save: a new home screen app. It opens the game's own save menu (the same as the safehouse bed),
        so you can save anywhere outside missions and without a wanted level.
        Home screen: Phone, Messages, Music, Contacts and Settings have their real icon colours again (they were all blue).
        Notes, Mail, eyefind and Weather now work: Up/Down to pick, Enter to open a note, an email, a web page or a
        day's forecast, Back to return.
        Mail: Left/Right switch between Primary, Transactions, Updates and Promos, each with its own emails.
        Calling someone from a text (Options > Call) opens their contact card: Call, plus the activities they offer.
        Contacts open as a card too.
        Music: Self-Actualization FM, Vice City FM and RamJam FM added, with their logos.
        Fixed: a blank white screen when you took the phone out after a call while a new text was waiting.
        Fixed: "Cancel" cut off in the Messages options; missing lines between list rows.
        Fixed: Maps' hint line could come out garbled in busy areas (pins are capped to the nearest ones).
  1.1.1 - A new text no longer takes the phone out: a banner at the bottom of the screen, you keep control.
          Messages rebuilt: one row per text, a chat view with the sender, Options as an action sheet
          (Call / Delete); moving and going back work everywhere; opening Messages with a new text goes to the inbox
          (it no longer shows a blank white screen).
          Photos: the gallery file is never rewritten while the game has it loaded (after scripts restart).
  1.1 - Music: every station now plays the one you picked (the Complete Edition counts the episode stations in between).
        Clock: Enter opens an alarm to set its hour, minute and on/off; a ringing alarm makes the phone peek up with
        an Alarm card and the controller vibrates.
        Settings: Wi-Fi, Bluetooth, Cellular and Notifications switch on and off (Notifications off = no text peeks).
        Games removed from the home screen (there was no app behind it).
  1.0 - First release.

CREDITS
  iFruit Phone by itsdeeezy (made with Claude). GTA IV by Rockstar Games. Radio station logos and map tiles come from the game.
  Built on FusionFix (ThirteenAG), ScriptHookDotNet, Ultimate ASI Loader, and the GTA IV RTX compatibility mod (xoxor4d).

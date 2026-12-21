# OpenTTD Android {{VERSION}}

This is version {{VERSION}} of the OpenTTD Android port.

## What changed
- Faster updates: the base graphics, sound and music sets now sit in their own archive that is not unpacked again when it is already on the phone. Only the small game data archive is checked after an update, so the first start after an update stays fast.
- The app no longer closes and restarts itself on the first launch after an update. Settings are kept, so the game starts directly.
- Ported to OpenTTD 16.0 final. Includes the two fixes from upstream 16.0: the out-of-bounds access after a NewGRF change in a running game (PR #16283) and the updated team-chat strings (PR #16164).
- Fixed the on-screen UI on Android: the game now uses the safe drawing area, so the left and right toolbars and the bottom status bar stay clear of the status bar, camera cutout, rounded corners and navigation bar on any screen size or aspect ratio.
- The UI re-lays out after rotation and after window size changes.
- Fixed tooltips blocking clicks: tooltips are now click-through, so dropdown menus and submenus open from the top toolbar (and other windows) can be clicked even when a tooltip is showing over them.
- Fixed the top menu bar layout: when the main toolbar is set to the top, it and its dropdowns stay inside the safe area. The SDL view no longer falls back to the full window size a couple of seconds after start, which could move or misplace the menu and touch input.
- Hardened Android window/surface recreation on safe-area size changes and rotation, and avoided unnecessary SDL surface rebuilds.
- Multiplayer sync: these changes do not touch game state, random numbers, timing or input logic. Joining an OpenTTD 16 server is unchanged from desktop.
- Built from the current source in this repository.
- Includes touch controls, on-screen keyboard, Android storage paths, and the free base sets (OpenGFX, OpenSFX, OpenMSX).

## How to install
1. Download `app-release.apk` from this release.
2. On your phone, allow installing apps from unknown sources for your browser or file manager.
3. Open the downloaded APK and install it.
4. It installs beside the Play Store copy; it does not replace it.

## Known limits
- This app is not published on Google Play or F-Droid under the official listing.
- Updates must be installed from this release page.
- Newer APKs use a new signing key. If you already have an older build signed with a different key, uninstall it first or install this one as a new app.

## Report a bug
Report problems at https://github.com/steamytooolz-commits/openttd-android/issues.
Please include your phone model and Android version.
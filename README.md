# OpenTTD Android 16.0-RC3

Android port of OpenTTD 16.0-RC3 with touch controls, on-screen keyboard, Android storage paths, and free base sets (OpenGFX, OpenSFX, OpenMSX).

Built APK is attached to the `latest-apk` release.

## Install

1. Download `app-release.apk` from the `latest-apk` release.
2. Allow installing apps from unknown sources in your Android settings.
3. Open the APK and install it. It installs beside the Play Store copy.

## Android screen layout

OpenTTD draws both side toolbars and the bottom status bar inside its own SDL screen. On Android 15 (`targetSdk 35`) the app is forced edge-to-edge, so the window covers the system bars and display cutout. The port keeps the whole UI inside the safe area with two small local changes:

- `android/wrapper-safe-insets.patch` is applied to the SDL Android wrapper by `.github/workflows/build-apk.yml`. It pads the SDL view by the stable system-bar and display-cutout insets (`MainActivity.java`) and makes `getDisplayMetrics()` report the safe drawing area (`Video.java`). It also keeps the wrapper's delayed resize check on the padded SDL view size (not the full window) and makes `getDisplayMetrics()` safe when the activity is gone or the call fails. If the wrapper commit changes, regenerate this patch and keep these changes.
- `openttd/src/video/sdl_v.cpp` checks the safe display size from the SDL video driver and, when it changes (rotation, system bars, window resize), recreates the main surface at 75% of the new safe size. It only recreates the surface when the 75% target size actually changes. OpenTTD then re-lays out its windows, including both vertical toolbars.
- `openttd/src/window.cpp`: `FindWindowFromPt()` skips `WindowClass::ToolTips`, so tooltips are click-through and cannot take mouse input from dropdowns, menus or other windows under them.

No game logic or multiplayer-sync code is changed. When updating OpenTTD, keep the small `__ANDROID__` block in `VideoDriver_SDL::InputLoop()`, the `_last_display_metrics` update in `VideoDriver_SDL::Start()`, and the tooltip skip in `FindWindowFromPt()`.

## Report a bug

Open an issue at https://github.com/steamytooolz-commits/openttd-android/issues.
Include your phone model and Android version.

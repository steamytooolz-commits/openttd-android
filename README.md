# OpenTTD Android 16.0-RC3

Android port of OpenTTD 16.0-RC3 with touch controls, on-screen keyboard, Android storage paths, and free base sets (OpenGFX, OpenSFX, OpenMSX).

Built APK is attached to the `latest-apk` release.

## Install

1. Download `app-release.apk` from the `latest-apk` release.
2. Allow installing apps from unknown sources in your Android settings.
3. Open the APK and install it. It installs beside the Play Store copy.

## Android screen layout

OpenTTD draws both side toolbars and the bottom status bar inside its own SDL screen. On Android 15 (`targetSdk 35`) the app is forced edge-to-edge, so the window covers the system bars and display cutout. The port keeps the whole UI inside the safe area with two small local changes:

- `android/wrapper-safe-insets.patch` is applied to the SDL Android wrapper by `.github/workflows/build-apk.yml`. It pads the SDL view by the stable system-bar and display-cutout insets (`MainActivity.java`) and makes `getDisplayMetrics()` report the safe drawing area (`Video.java`). If the wrapper commit changes, regenerate this patch and keep only these two changes.
- `openttd/src/video/sdl_v.cpp` checks the safe display size from the SDL video driver and, when it changes (rotation, system bars, window resize), recreates the main surface at 75% of the new safe size. OpenTTD then re-lays out its windows, including both vertical toolbars.

No game logic is changed. When updating OpenTTD, keep the small `__ANDROID__` block in `VideoDriver_SDL::InputLoop()` and the `_last_display_metrics` update in `VideoDriver_SDL::Start()`.

## Report a bug

Open an issue at https://github.com/steamytooolz-commits/openttd-android/issues.
Include your phone model and Android version.

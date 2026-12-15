# Burgergame Instructions — Android

Version: **1.0.0**

This is an offline-capable Android guide app for the scripts in the Burgergame repository.

## Included guides

- Enemy Loadout Sandbox: setup, controls, configuration, bank/income, cannon, mobile menu and troubleshooting.
- All 24 loadout configuration files, including their configured slot names and default unit levels.
- Frosted NPC Avatar Changer V5: basic use, presets, appearance lock and supported customization.

The guide is bundled in app/src/main/assets/index.html, so it can be opened without an internet connection.

## Build an APK

The repository workflow **Build Burgergame Instruction App** builds a debug APK.

1. Open the repository's **Actions** tab.
2. Select **Build Burgergame Instruction App**.
3. Choose **Run workflow**.
4. When the workflow finishes, open its run and download the **Burgergame-Instructions-v1.0.0** artifact.
5. Extract the artifact to get app-debug.apk.

A tag beginning with v also triggers a build and attaches the APK to that GitHub Release.

## App icon

The launcher icon lives in app/src/main/res as standard PNG mipmaps for every density plus an adaptive icon (mipmap-anydpi-v26). To change it, replace the ic_launcher.png and ic_launcher_foreground.png files in each mipmap folder; no build-time steps are needed.

## Project layout

- app/src/main/assets/index.html — offline guide and searchable interface.
- app/src/main/java/com/burgergame/instructions/MainActivity.kt — Android WebView activity.
- app/src/main/res/mipmap-* — launcher icons.
- app/build.gradle.kts — Android app and version settings.

The APK produced by CI is a debug-signed installable build. A separately managed release-signing key has not been configured.

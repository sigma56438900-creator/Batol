# Batol

Batol is a Unity 6 Android game project.

## Unity project

- Editor version: Unity `6000.3.29f1`
- Build target: Android APK
- Application ID: `com.sigma56438900.batol`
- Architecture: ARM64
- Scripting backend: IL2CPP
- Orientation: Portrait

Open the repository root in Unity Hub as a Unity project. The Android Build Support module (including Android SDK & NDK and OpenJDK) is required for local builds.

## Automated Android build

GitHub Actions builds the project in the cloud using GameCI:

1. Open **Actions → Build Batol Android APK**.
2. Select **Run workflow** to start a build manually. Changes to Unity project files on `main` also trigger a build.
3. When the run succeeds, open it and download the **Batol-Android-APK** artifact.

### Required Unity license secrets

Unity must be activated before its Editor can run in CI. In the repository, open **Settings → Secrets and variables → Actions → New repository secret** and add the three secrets required by GameCI:

- `UNITY_LICENSE` — the complete contents of your activated Unity `.ulf` license file.
- `UNITY_EMAIL` — the email address of the Unity account that owns that license.
- `UNITY_PASSWORD` — the password for that Unity account.

Do not put these values in source files, commits, chat messages, or screenshots. Add them directly in GitHub's secret form. Never share your Unity password or license file with anyone.

For a Unity Personal license, GameCI's activation guide explains how to activate it in Unity Hub and locate the `.ulf` file: https://game.ci/docs/github/activation/

## Project bootstrap note

If `Assets/Scenes/Main.unity` does not exist, the build command creates a minimal placeholder scene so the Android build pipeline can be tested. That placeholder is not the finished Batol game; gameplay, characters, court, menus, and match logic still need to be implemented.

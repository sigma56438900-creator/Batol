# Batol

Batol is a Unity Android game project.

## Unity version

- Unity 6.3 LTS: `6000.3.29f1`
- Android build target

Open the repository root as a project in Unity Hub.

## Automated Android build

The GitHub Actions workflow is at `.github/workflows/unity-android.yml`.
Run it from **Actions → Build Batol Android APK → Run workflow**, or push changes to the tracked Unity project folders on `main`.

Before the first build, add these repository Actions secrets:

- `UNITY_LICENSE` — the Unity license file contents for GameCI.
- `UNITY_EMAIL` — Unity account email used for activation.
- `UNITY_PASSWORD` — Unity account password used for activation.

Do not put license credentials in project files or commit them.

After a successful run, download **Batol-Android-APK** from the workflow run's Artifacts section.

The build command creates a small starter scene only if `Assets/Scenes/Main.unity` does not exist. This is a project bootstrap, not the finished game.

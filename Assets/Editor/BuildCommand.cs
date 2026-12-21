using System;
using System.IO;
using UnityEditor;
using UnityEditor.Build.Reporting;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Batol.Editor
{
    /// <summary>
    /// Entry point used by GitHub Actions to build the Android APK.
    /// Creates a temporary starter scene only when the project has no main scene.
    /// </summary>
    public static class BuildCommand
    {
        public static void BuildAndroid()
        {
            try
            {
                const string scenePath = "Assets/Scenes/Main.unity";
                const string outputPath = "build/Android/Batol.apk";

                Directory.CreateDirectory("Assets/Scenes");
                Directory.CreateDirectory("build/Android");

                if (!File.Exists(scenePath))
                    CreateStarterScene(scenePath);

                EditorBuildSettings.scenes = new[]
                {
                    new EditorBuildSettingsScene(scenePath, true)
                };

                PlayerSettings.productName = "Batol";
                PlayerSettings.companyName = "Batol Studio";
                PlayerSettings.SetApplicationIdentifier(BuildTargetGroup.Android, "com.sigma56438900.batol");
                PlayerSettings.defaultInterfaceOrientation = UIOrientation.Portrait;
                PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;
                PlayerSettings.SetScriptingBackend(BuildTargetGroup.Android, ScriptingImplementation.IL2CPP);
                EditorUserBuildSettings.buildAppBundle = false;

                var report = BuildPipeline.BuildPlayer(new BuildPlayerOptions
                {
                    scenes = new[] { scenePath },
                    locationPathName = outputPath,
                    target = BuildTarget.Android,
                    options = BuildOptions.None
                });

                if (report.summary.result != BuildResult.Succeeded)
                    throw new Exception($"Android build failed: {report.summary.result}. Errors: {report.summary.totalErrors}");

                Debug.Log($"BATOL_APK_PATH={Path.GetFullPath(outputPath)}");
                Debug.Log($"BATOL_BUILD_SIZE={report.summary.totalSize} bytes");
            }
            catch (Exception exception)
            {
                Debug.LogException(exception);
                EditorApplication.Exit(1);
            }
        }

        private static void CreateStarterScene(string scenePath)
        {
            var scene = EditorSceneManager.NewScene(NewSceneSetup.DefaultGameObjects, NewSceneMode.Single);
            var floor = GameObject.CreatePrimitive(PrimitiveType.Plane);
            floor.name = "Starter Floor";
            floor.transform.localScale = new Vector3(2f, 1f, 2f);
            var ball = GameObject.CreatePrimitive(PrimitiveType.Sphere);
            ball.name = "Basketball Placeholder";
            ball.transform.position = new Vector3(0f, 0.5f, 0f);
            ball.transform.localScale = Vector3.one * 0.5f;
            var camera = Camera.main;
            if (camera != null)
            {
                camera.transform.position = new Vector3(0f, 5f, -8f);
                camera.transform.rotation = Quaternion.Euler(25f, 0f, 0f);
                camera.clearFlags = CameraClearFlags.SolidColor;
                camera.backgroundColor = new Color(0.12f, 0.16f, 0.22f);
            }
            EditorSceneManager.SaveScene(scene, scenePath);
        }
    }
}

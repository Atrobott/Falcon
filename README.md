# Falcon for Android

Falcon is a native Kotlin launcher for running a local llama.cpp model on an arm64 Android device. This folder contains the Android project source and a debug APK.

If you want it for windows check out installer in release.

## Included

- Android source, JNI/CMake configuration, Gradle wrapper, and GitHub Actions workflow
- `Falcon-debug.apk`, a debug build for arm64-v8a devices
- No model weights. Import a `.gguf` model from your phone or copy one from a PC and choose it in Falcon's Model Library.

## Install

Copy `Falcon-debug.apk` to an arm64 Android phone and open it. If Android asks, allow your file manager to install apps.

## Build from source

Requirements: JDK 17, Android SDK platform 35, Android NDK `27.0.12077973`, and CMake `3.22.1`.

From this folder, run:

```powershell
.\gradlew.bat assembleDebug
```

The output APK is `app\build\outputs\apk\debug\app-debug.apk`. A first build may need network access to obtain Gradle and llama.cpp/UI build dependencies. The included GitHub Actions workflow also builds and uploads a debug APK.

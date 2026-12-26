# Android architecture

Native Kotlin port of the Windows Local AI Assistant launcher.

- Android: minSdk 26, targetSdk 34, arm64-v8a only. Launcher matches the Windows matte #131314 background and #1e1f20 status panel, with live model and free-RAM status plus two primary actions.
- CMake FetchContent builds the official ggml-org/llama.cpp `llama-server`, with `LLAMA_BUILD_UI` enabled. CMake stages the executable (named `libllama_server.so`) in the arm64 native library directory. JNI starts it on 127.0.0.1:8080 with context 1024 and metrics; WebView displays the server's bundled official UI.
- Model downloads/imports go to `filesDir/models`. The default model is Qwen2.5-3B-Instruct Q4_K_M; the manager also offers 1.5B Q4_K_M.
- Native tools: Android framework SQLiteOpenHelper uses FTS5 BM25 when available and a LIKE fallback otherwise; PDFBox extracts and indexes passages. ML Kit handles screenshot OCR and clipboard prompt presets. PROCESS_TEXT and SEND intents are registered.
- GitHub Actions builds a debug APK with JDK 17, Android SDK/NDK, and CMake. Gradle wrapper distribution/cache defaults to this workspace; no Android Studio install or local C: build is required.

## Cloud build

After committing and pushing to `main` or `master`, open the repository's Actions tab and download `local-ai-assistant-debug-apk` from the completed Build Android APK run. You can also start it with Actions → Build Android APK → Run workflow.


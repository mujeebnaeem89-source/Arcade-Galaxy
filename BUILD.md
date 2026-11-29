# Arcade Galaxy: build the APK

This is an Android Studio project. The game is in `app/src/main/assets/index.html`, and the whole game runs offline inside the app.

## 1. Build the APK (about 5 minutes)

1. Install **Android Studio** (Hedgehog 2023.1.1 or newer) from https://developer.android.com/studio.
2. Open Android Studio, choose **Open**, and select this `ArcadeGalaxy-AS` folder.
3. Wait for the Gradle sync to finish. The first sync downloads the SDK and dependencies, so it can take a few minutes.
4. Go to **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
5. When it finishes, click **locate**. The file is `app/build/outputs/apk/debug/app-debug.apk`.

## 2. Install on your phone

1. Copy `app-debug.apk` to the phone (USB, Google Drive, WhatsApp to yourself, etc.).
2. Open it on the phone. Allow **Install unknown apps** for the app you opened it from, then tap **Install**.
3. Open **Arcade Galaxy** from the app drawer.

Or, with USB debugging on: connect the phone and press the green **Run ▶** button in Android Studio.

## Notes

- Minimum Android version: 7.0 (API 24).
- The game stays in portrait mode, runs full-screen, and keeps the screen on while playing.
- Android back button: during a game it returns to the game list; on the list it closes the app.
- Best scores and the sound setting are saved on the phone.
- Debug APKs are fine for testing. For Play Store, use **Build → Generate Signed Bundle / APK**.

## Updating the game later

Replace `app/src/main/assets/index.html` with the new version, then build the APK again.

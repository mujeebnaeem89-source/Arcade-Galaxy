# Arcade Galaxy: signed release APK and Play Store bundle

Do these steps once on your own computer. Keep your keystore safe. If you lose it, you cannot publish updates to the same app.

## 1. Create your signing key (one time only)

Open a terminal (Android Studio's terminal is fine). `keytool` comes with Android Studio's bundled JDK.

```
mkdir -p ../release-key
keytool -genkeypair -v -keystore ../release-key/arcade-galaxy.jks -keyalg RSA -keysize 2048 -validity 10000 -alias arcade-galaxy
```

keytool asks for a password (write it down!), your name, and so on. Remember the store password and the key password.

Back up `release-key/arcade-galaxy.jks` and its passwords somewhere safe (password manager, encrypted drive).

## 2. Add your passwords

Copy `keystore.properties.example` to `keystore.properties` in the `ArcadeGalaxy-AS` folder, then fill in the values:

```
storeFile=../release-key/arcade-galaxy.jks
storePassword=your store password
keyAlias=arcade-galaxy
keyPassword=your key password
```

`keystore.properties` is git-ignored. Do not share it.

## 3. Build a signed release APK

In Android Studio: **Build → Generate Signed Bundle / APK → APK → Next**, choose `release-key/arcade-galaxy.jks`, enter the passwords, select **release**, then **Finish**.

Or from the terminal in the project folder:

```
./gradlew assembleRelease
```

Output: `app/build/outputs/apk/release/app-release.apk`

## 4. Build an Android App Bundle for Play Store

Play Store needs an `.aab` file, not an APK. In Android Studio: **Build → Generate Signed Bundle / APK → Android App Bundle → Next**, pick the same key, select **release**, then **Finish**.

Output: `app/build/outputs/bundle/release/app-release.aab`

## 5. Upload to Google Play Console

1. Create a developer account at https://play.google.com/console (one-time US$25 fee).
2. Create a new app, then complete the store listing, content rating, privacy policy, and data safety form.
3. Go to **Testing → Internal testing** (or **Production**), create a release, and upload `app-release.aab`.
4. Google checks the app and then you can roll it out.

## Version updates

When you change the game:
1. Replace `app/src/main/assets/index.html` with the new file.
2. Raise `versionCode` by 1 and update `versionName` in `app/build.gradle` (for example 2 and "1.1").
3. Build a new signed `.aab` using the same keystore, and upload it to Play Console.

## Notes

- Release builds are minified (`minifyEnabled true`), which makes the APK smaller.
- If `keystore.properties` is missing, the release build is created but left unsigned. Play Store will not accept unsigned builds, so finish step 2 before uploading.

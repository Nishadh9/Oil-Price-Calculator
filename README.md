# Oil P&L Calculator

Flutter app for Android, iOS, and web:

- Oil profit and loss calculation
- Settings-driven formula values
- English and Gujarati UI
- Local history storage on device or browser
- Placeholder peanut page for future work

Main app code:

- `/Users/nishadhmarkana/Downloads/oil app/oil-flutter/lib/main.dart`

## Local development

```bash
cd "/Users/nishadhmarkana/Downloads/oil app/oil-flutter"
flutter pub get
flutter run
```

For web:

```bash
flutter run -d chrome
```

## Android APK build flow

### 1. Quick internal APK

This is useful for quick testing or internal sharing.

```bash
flutter build apk --debug
```

Output:

```text
build/app/outputs/flutter-apk/app-debug.apk
```

### 2. Signed release APK

This is the proper flow for a distributable APK.

#### Create a keystore

```bash
keytool -genkeypair -v \
  -keystore ~/upload-keystore.jks \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000 \
  -alias upload
```

#### Create `android/key.properties`

Copy the example file:

```bash
cp android/key.properties.example android/key.properties
```

Then fill in:

```properties
storeFile=/absolute/path/to/your-upload-keystore.jks
storePassword=your-store-password
keyAlias=upload
keyPassword=your-key-password
```

`android/key.properties` is ignored by git, so your secrets stay local.

#### Build the release APK

```bash
flutter build apk --release
```

Output:

```text
build/app/outputs/flutter-apk/app-release.apk
```

If `android/key.properties` is missing, the project falls back to the debug key for release builds. That is only for local testing and should not be used for real distribution.

## Free web deployment with Firebase Hosting

This app is set up for Firebase Hosting using:

- `firebase.json`
- `.firebaserc.example`

### 1. Install Firebase CLI

```bash
npm install -g firebase-tools
```

### 2. Log in

```bash
firebase login
```

### 3. Create a Firebase project

Use the Firebase console and create a free Spark plan project.

### 4. Create `.firebaserc`

Copy the template:

```bash
cp .firebaserc.example .firebaserc
```

Then replace the placeholder with your real Firebase project id.

### 5. Build the web app

```bash
./scripts/build_web.sh
```

This builds the app, stamps a unique `deploy_id` into `version.json`, cache-busts the Flutter entry scripts, and disables the Flutter service worker so returning users automatically get the latest deploy on a normal open (no hard refresh, no visible reload). User calculation history in the browser is preserved.

Output:

```text
build/web
```

### 6. Deploy

```bash
firebase deploy
```

After deployment, Firebase gives you a public hosting URL. Anyone with that link can open the app from anywhere without your Mac running the project.

### Redeploy after changes

```bash
./scripts/build_web.sh
firebase deploy
```

## Production checklist

- Set a real Android signing keystore in `android/key.properties`
- Confirm release APK builds successfully
- Confirm app launches on a real Android phone
- Confirm settings, history, and language persist after app restart
- Confirm `flutter build web` succeeds
- Confirm Firebase-hosted app loads from the public URL
- Confirm settings, history, and language persist after browser refresh
- Replace default launcher and web icons before public release if needed

## Verification commands

```bash
flutter analyze
flutter test
flutter build web
flutter build apk --debug
```

## Notes

- Web hosting is configured for Firebase Hosting with `build/web` as the public directory.
- Android release signing is configured through `android/key.properties`.
- iOS project files are present, but App Store or TestFlight distribution is not part of this setup yet.

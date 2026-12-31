# Space App (Route Mobile Diploma assignment)

## Run
    cd space_app
    flutter create .        # adds android/ios folders, keeps lib/ and pubspec.yaml
    rm -f test/widget_test.dart   # default counter test does not apply
    flutter pub get
    flutter run

## Required platform settings for flutter_3d_controller
Android, `android/app/src/main/AndroidManifest.xml`:
- `<uses-permission android:name="android.permission.INTERNET"/>` above `<application>`
- `android:usesCleartextTraffic="true"` inside `<application ...>`
- minSdk 21 or higher (`android/app/build.gradle` or `build.gradle.kts`)

iOS, `ios/Runner/Info.plist`:
    <key>io.flutter.embedded_views_preview</key><true/>

## Add the course assets (not included)
- `assets/models/`: mercury, venus, earth, mars, jupiter, saturn, uranus, neptune `.glb`
- `assets/images/`: venus, mars, jupiter, saturn, uranus, neptune `.png`
Lowercase names. Missing files show a placeholder or the flat image.

## Check against the Details Sheet
`lib/models/planet.dart`: Earth's text and figures are copied from the design.
The other planets' text, taglines and figures are stand-ins.

# movie_app

A Flutter movie browser powered by [The Movie Database (TMDB)](https://www.themoviedb.org/). It shows now playing, popular, upcoming and top rated movies, movie details with recommendations, search, favorites, and a map screen.

| Home | Details | See more | Search |
|------|---------|----------|--------|
| ![Home](docs/screenshots/home.png) | ![Details](docs/screenshots/details.png) | ![Popular](docs/screenshots/popular.png) | ![Search](docs/screenshots/search.png) |

Screenshots were taken from the web build in an earlier review; they have not been re-captured on this branch (see Verification). Trailers (WebView/YouTube), the map and geolocation are not available on web.

## Requirements

- Flutter stable with Dart SDK `>=3.4 <4.0`
- A TMDB v3 API key (the short "API Key", not the long read access token). Create one in your TMDB account under Settings > API.

## Run

No secret is stored in the repo. Pass the keys at build or run time with `--dart-define`:

```bash
flutter pub get
flutter run --dart-define=TMDB_API_KEY=your_tmdb_v3_key
```

Web:

```bash
flutter run -d chrome --dart-define=TMDB_API_KEY=your_tmdb_v3_key
flutter build web --dart-define=TMDB_API_KEY=your_tmdb_v3_key
```

| Define | Required | Purpose |
|--------|----------|---------|
| `TMDB_API_KEY` | yes | TMDB v3 API key. Without it every request fails. |
| `WIREDASH_PROJECT_ID` | no | Wiredash project id for the feedback screen. |
| `WIREDASH_SECRET` | no | Wiredash secret. Without both, the app runs but feedback is not sent. |

Do not commit these values. For local use, keep them in a file outside the repo and pass them in, for example `--dart-define-from-file=../movie_app.env.json`.

## Google Maps key (map screen)

The map screen uses `google_maps_flutter`, which needs your own Google Maps API key on each platform. The key is not part of this repo. Add it locally and keep it out of commits:

- Android: in `android/app/src/main/AndroidManifest.xml`, inside `<application>`, add
  `<meta-data android:name="com.google.android.geo.API_KEY" android:value="YOUR_MAPS_KEY"/>`
- iOS: in `ios/Runner/AppDelegate.swift`, `import GoogleMaps` and call `GMSServices.provideAPIKey("YOUR_MAPS_KEY")` in `application(_:didFinishLaunchingWithOptions:)`.
- Web: add the Maps JavaScript API script with your key to `web/index.html`.

Restrict the key to your app (package name or bundle id) in the Google Cloud console.

## Dependency note

`flutter_inappwebview_android` 1.1.3, which the stable `flutter_inappwebview` resolves to, still asks Gradle
for `getDefaultProguardFile('proguard-android.txt')`, and AGP 9 refuses that, so the Android build failed.
The fix only exists in the 1.2.0 line, which is still a pre-release, so `pubspec.yaml` pins that one
implementation under `dependency_overrides` and leaves the rest of the family on the stable release.

## Verification

Checked on this branch:

- `flutter analyze`: no issues. The cleanup fixed 94 of them in code, with no `// ignore` comments and no lint rules turned off: the `material_ui` import migration, `super.` parameters, explicit parameter types, camelCase field names (the JSON keys are unchanged), `const` constructors, and the file names under `domain/useCase`.
- `flutter test`: 3 tests pass. They replace the default counter test that shipped with the project and could never pass here; they cover `MovieModel.fromJson`, `MovieDetailsModel.fromJson` including the genre list, and value equality.
- The CI workflow in `.github/workflows/flutter.yml` runs analyze, the tests and a debug APK build; the first push is its first real run.

Not checked on this branch: the app running against TMDB. The screenshots above come from the earlier review's web build and have not been re-captured, because a fresh capture needs a TMDB v3 API key and the repo holds none.

## Notes

- If a key was ever committed, rotate it. Old keys stay in git history.
- Packages were upgraded and a single shared `Dio` client is used for all network calls.

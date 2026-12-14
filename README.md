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

Two Android implementations are pinned in `pubspec.yaml` under `dependency_overrides`, because the versions
the stable plugins resolve to no longer build on a current toolchain:

- `flutter_inappwebview_android` 1.1.3 asks Gradle for `getDefaultProguardFile('proguard-android.txt')`,
  which AGP 9 refuses. The fix is in the 1.2.0 line, still a pre-release, so only that implementation is
  pinned to `1.2.0-beta.3` and the rest of the family stays on the stable release.
- `google_maps_flutter_android` 2.21.0 pulls `flutter_plugin_android_lifecycle` 2.0.15, whose Java source
  no longer compiles against the current Android embedding. Pinned forward to 2.0.35, the current stable.

Both are the plugin's own code, not this app's, and both are noted here so the pins are not mistaken for
this app's choices.

## Verification

Checked on this branch:

- `flutter analyze`: no issues. The cleanup fixed 94 of them in code, with no `// ignore` comments and no lint rules turned off: the `material_ui` import migration, `super.` parameters, explicit parameter types, camelCase field names (the JSON keys are unchanged), `const` constructors, and the file names under `domain/useCase`.
- `flutter test`: 3 tests pass. They replace the default counter test that shipped with the project and could never pass here; they cover `MovieModel.fromJson`, `MovieDetailsModel.fromJson` including the genre list, and value equality.
- The CI workflow in `.github/workflows/flutter.yml` runs analyze, the tests and a debug APK build; the first push is its first real run.

Not checked on this branch: the app running against TMDB. The screenshots above come from the earlier review's web build and have not been re-captured, because a fresh capture needs a TMDB v3 API key and the repo holds none.

## Notes

- If a key was ever committed, rotate it. Old keys stay in git history.
- Packages were upgraded and a single shared `Dio` client is used for all network calls.

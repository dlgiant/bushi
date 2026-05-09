# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project status

`bushi` is a **Flutter app** for teaching martial-arts technique step by step. The repo currently contains a hand-written scaffold of the SDK-agnostic Flutter project files (`pubspec.yaml`, `analysis_options.yaml`, `lib/main.dart`, `test/widget_test.dart`, `.gitignore`, `.metadata`). It is otherwise greenfield — none of the features in `BACKLOG.md` are implemented.

**Important**: the platform-specific folders (`android/`, `ios/`, `web/`, `linux/`, `macos/`, `windows/`) have **not** been generated. Before the app can be built or run on a device, run:

```sh
flutter create .
```

from the repo root with Flutter installed locally. That command fills in the platform folders without overwriting the existing `lib/`, `test/`, or `pubspec.yaml`.

## Commands

These assume Flutter is installed and on `PATH`.

```sh
flutter pub get                         # fetch dependencies
flutter analyze                         # static analysis (uses analysis_options.yaml)
flutter test                            # run all tests
flutter test test/widget_test.dart      # run a single test file
flutter test --name "renders title"     # run tests whose name matches
flutter run                             # run on the default connected device
flutter run -d chrome                   # run on web (requires `flutter create .` first)
flutter format .                        # format Dart sources
```

## Code layout

- `lib/main.dart` — app entry point. `BushiApp` is the root `MaterialApp`; `HomePage` is the placeholder landing screen.
- `test/` — widget tests; mirror the structure of `lib/` as the app grows.
- `pubspec.yaml` — package metadata and dependencies. App package name is `bushi`, so imports inside the app use `package:bushi/...`.
- `analysis_options.yaml` — extends `flutter_lints` and additionally enforces `prefer_single_quotes` and `require_trailing_commas`.

## Multi-angle video playback

The headline feature is **multi-angle video**: each technique is several short clips shot from different key positions (front, side, overhead, partner POV). The player must let the user switch angle, pause, scrub, and slow down — these come from the BACKLOG bullet, not from the libraries.

Dependencies (declared in `pubspec.yaml`):

- [`video_player`](https://pub.dev/packages/video_player) — official low-level playback engine (mp4 / HLS). Use one `VideoPlayerController` per angle and keep them in sync via the controller's `position` stream when switching.
- [`chewie`](https://pub.dev/packages/chewie) — wraps `video_player` with a Material/Cupertino control bar, fullscreen, and aspect-ratio handling. Skip it if a fully custom UI is preferred.

A scaffold widget — `MultiAngleVideoPlayer` in `lib/widgets/multi_angle_video_player.dart` — implements the synchronization pattern: one `VideoPlayerController` per angle, all initialized up front, with `_switchAngle` capturing the old position/playing state and applying it to the new controller. Reuse / extend it rather than reimplementing the sync logic.

When adding bundled clips:

1. Place `.mp4` / `.webm` files under `assets/videos/<technique>/<angle>.mp4` so the angle name is a stable key.
2. Declare the folder under `flutter:` → `assets:` in `pubspec.yaml` (a folder path with a trailing `/` picks up everything inside).
3. Pass a `List<VideoAngle>` to `MultiAngleVideoPlayer` — each angle is `(name, assetPath)`.

Platform notes (apply once `flutter create .` has been run):

- **iOS**: `video_player` requires no extra `Info.plist` entries for *bundled* assets; remote HTTPS streams also work out of the box. Only add `NSAppTransportSecurity` exceptions if you load plain-HTTP video.
- **Android**: needs `INTERNET` in `AndroidManifest.xml` only for remote streams; bundled assets need nothing extra.
- **Web**: `video_player` supports browser playback for codecs the browser supports; HLS may need a separate path.

## Conventions

- Match the existing lint rules: single quotes for strings, trailing commas on multi-line argument lists/collections. `flutter analyze` will flag violations.
- Keep `BACKLOG.md` in sync with feature scope. The checklist mirrors the feature bullets in `README.md` — when a feature ships, tick the box; when scope changes, update both files.

## Notes for future scaffolding work

- Don't commit `pubspec.lock` (already in `.gitignore`) until the team decides on a lock policy; for an app this can be appropriate to commit later.
- When platform folders are generated via `flutter create .`, review the diff before committing — `flutter create` can rewrite files like `analysis_options.yaml` or add platform code that should be sanity-checked.

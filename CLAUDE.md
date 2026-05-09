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

## 3D model rendering

The "3D models" feature uses [`flutter_3d_controller`](https://pub.dev/packages/flutter_3d_controller) (declared in `pubspec.yaml`). It renders glTF/GLB assets and exposes playback controls (play/pause animation, change animation, camera orbit) — these map directly to the BACKLOG bullet (rotate, pause, frame-step).

When adding bundled 3D assets:

1. Place `.glb` / `.gltf` files under `assets/models/`.
2. Declare them under `flutter:` → `assets:` in `pubspec.yaml`.
3. Load with `Flutter3DController` + the `Flutter3DViewer` widget; see the package README for the current API.

iOS note: `flutter_3d_controller` falls back to a WebView on some platforms, so once `ios/` is generated, ensure `Info.plist` permits the embedded WebView (the package docs are the source of truth here — don't pre-emptively add entries).

## Conventions

- Match the existing lint rules: single quotes for strings, trailing commas on multi-line argument lists/collections. `flutter analyze` will flag violations.
- Keep `BACKLOG.md` in sync with feature scope. The checklist mirrors the feature bullets in `README.md` — when a feature ships, tick the box; when scope changes, update both files.

## Notes for future scaffolding work

- Don't commit `pubspec.lock` (already in `.gitignore`) until the team decides on a lock policy; for an app this can be appropriate to commit later.
- When platform folders are generated via `flutter create .`, review the diff before committing — `flutter create` can rewrite files like `analysis_options.yaml` or add platform code that should be sanity-checked.

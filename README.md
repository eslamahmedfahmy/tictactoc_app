# tictactoc_app

Tic tac toe in Flutter: pick a side, then play against the computer (minimax) or against a friend.

![Home](docs/screenshots/home.png)

No account, no network, no key: the game runs entirely on the device.

## Run it

```bash
flutter pub get
flutter run            # or: flutter run -d chrome
```

## Project layout

```
lib/main.dart                  app entry point
lib/src/app_root.dart          the root widget
lib/page/home_screen.dart      the "choose your play mode" screen
lib/page/pick_side.dart        pick X or O
lib/page/game_screen.dart      the board and the game over dialog
lib/bloc/tic_tac_toe/          the cubit, its state and the minimax AI
lib/component/                 the small shared widgets
test/                          widget and unit tests
web/                           web target, used for the screenshot above
```

## Verification

| Check | Command | Result |
| --- | --- | --- |
| Static analysis | `flutter analyze` | No issues found (16 before) |
| Tests | `flutter test` | 2 tests passed |
| Web build | `flutter build web --release` | Built `build/web` |
| Screenshot | headless Chrome at 390x844 against that build | `docs/screenshots/home.png` |
| Android APK | `flutter build apk --debug` | Run by GitHub Actions on every push and pull request |

What the branch changed to get there:

- `flutter_lints` was written inside the `flutter_launcher_icons` block of `pubspec.yaml`, so it was never a
  real dev dependency and the lint set in `analysis_options.yaml` never loaded. Moved to `dev_dependencies`,
  which is why the analyzer then reported 16 real issues instead of the 9 it showed before; all 16 are fixed.
- The Material import moved to `material_ui` in ten files, the deprecated `Radio` `groupValue`/`onChanged`
  pair became a `RadioGroup` ancestor, `print` became `developer.log`, and the snake_case renames
  (`Pick_side.dart` to `pick_side.dart`, `SacendryPlayer` to `sacendryPlayer`, `Pos1..3` to `pos1..3`) are
  done with their usages.
- `scourX`, `scourY` and `gameEnd` were `late` with no initialiser, so reading them before a game started
  threw `LateInitializationError`. They now have defaults.
- The project had no `test/` directory, so the CI workflow's test step had nothing to run. Added a widget test
  for the home screen and a unit test that a new cubit starts with an empty board. 2/2 pass.
- Android was on the 2022 Gradle setup, which current Flutter refuses to build, so the APK step would have
  failed. Moved to Gradle 9.5.0 / AGP 9.3.1 / Kotlin 2.4.20 with the same applicationId and namespace.
- MIT LICENSE, the CI workflow and a `.gitignore`.

Not verified: the Android APK beyond what CI runs, and nothing was tested on a physical device.

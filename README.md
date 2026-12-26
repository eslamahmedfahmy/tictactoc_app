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

```sh
flutter analyze
flutter test
```

The side you pick goes first. Restarting a round clears the board and keeps the match score. Tests cover both computer sides and legal moves in a two-player game. CI also checks the Android debug build.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tictactoc_app/bloc/tic_tac_toe/tic_tac_toe_cubit.dart';
import 'package:tictactoc_app/page/home_screen.dart';

void main() {
  testWidgets('the home screen offers a game against the computer',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(BlocProvider(
      create: (_) => TicTacToeCubit(),
      child: const MaterialApp(home: HomeScreen()),
    ));
    await tester.pump();

    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.text('Play the computer'), findsOneWidget);
  });

  testWidgets('starting as O shows the correct labels on a narrow phone',
      (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final cubit = TicTacToeCubit();
    addTearDown(cubit.close);

    await tester.pumpWidget(BlocProvider.value(
      value: cubit,
      child: const MaterialApp(home: HomeScreen()),
    ));
    await tester.tap(find.text('Play the computer'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Radio<String>).last);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('You (O)'), findsOneWidget);
    expect(find.text('Computer'), findsOneWidget);
    expect(find.text('Restart game'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('a new cubit starts with an empty board', () {
    final cubit = TicTacToeCubit();
    expect(cubit.board, hasLength(9));
    expect(cubit.board.every((cell) => cell.isEmpty), isTrue);
    expect(cubit.gameEnd, isFalse);
  });
}

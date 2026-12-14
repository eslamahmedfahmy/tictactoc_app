import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tictactoc_app/bloc/tic_tac_toe/tic_tac_toe_cubit.dart';
import 'package:tictactoc_app/page/home_screen.dart';

void main() {
  testWidgets('the home screen offers a game against the computer', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(BlocProvider(
      create: (_) => TicTacToeCubit(),
      child: const MaterialApp(home: HomeScreen()),
    ));
    await tester.pump();

    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.text('With Ai'), findsOneWidget);
  });

  test('a new cubit starts with an empty board', () {
    final cubit = TicTacToeCubit();
    expect(cubit.board, hasLength(9));
    expect(cubit.board.every((cell) => cell.isEmpty), isTrue);
    expect(cubit.gameEnd, isFalse);
  });
}

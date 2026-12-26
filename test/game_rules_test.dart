import 'package:flutter_test/flutter_test.dart';
import 'package:tictactoc_app/bloc/tic_tac_toe/tic_tac_toe_cubit.dart';

void main() {
  for (final player in ['X', 'O']) {
    test('computer playing opposite $player blocks an immediate win', () {
      final game = TicTacToeCubit();
      addTearDown(game.close);
      game.startMatch(playerMark: player, isAi: true);
      final computer = player == 'X' ? 'O' : 'X';

      game.play(0);
      expect(game.board[4], computer);
      game.play(1);
      expect(game.board[2], computer);
      expect(game.board.where((mark) => mark == player), hasLength(2));
      expect(game.board.where((mark) => mark == computer), hasLength(2));
    });
  }

  test('occupied and post-win taps do not change the board or consume a turn',
      () {
    final game = TicTacToeCubit();
    addTearDown(game.close);
    game.startMatch(playerMark: 'O', isAi: false);

    game.play(0);
    game.play(0);
    expect(game.board[0], 'O');
    game.play(3);
    expect(game.board[3], 'X');
    for (final index in [1, 4, 2]) {
      game.play(index);
    }
    expect(game.state, isA<TicTacToePlayerWon>());
    expect(game.playerScore, 1);
    final finishedBoard = game.board;
    game.play(8);
    expect(game.board, finishedBoard);
    expect(game.playerScore, 1);

    game.restartRound();
    expect(game.gameEnd, isFalse);
    expect(game.board, everyElement(isEmpty));
    expect(game.playerScore, 1);
    game.play(8);
    expect(game.board[8], 'O');
  });
}

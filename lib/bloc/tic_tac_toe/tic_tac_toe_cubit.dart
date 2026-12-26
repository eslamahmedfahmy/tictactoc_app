import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'tic_tac_toe_state.dart';

class TicTacToeCubit extends Cubit<TicTacToeState> {
  TicTacToeCubit() : super(TicTacToeInitial());

  static const _winningLines = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6],
  ];

  final _board = List.filled(9, '');
  List<String> get board => List.unmodifiable(_board);
  String playerMark = 'X';
  String get opponentMark => _otherMark(playerMark);
  String _turn = 'X';
  bool _isAi = false;
  bool gameEnd = false;
  int playerScore = 0;
  int opponentScore = 0;

  static String _otherMark(String mark) => mark == 'X' ? 'O' : 'X';

  void startMatch({required String playerMark, required bool isAi}) {
    this.playerMark = playerMark;
    _isAi = isAi;
    playerScore = 0;
    opponentScore = 0;
    restartRound();
  }

  void restartRound() {
    _board.fillRange(0, _board.length, '');
    _turn = playerMark;
    gameEnd = false;
    emit(TicTacToeInitial());
  }

  void play(int index) {
    if (gameEnd || _board[index].isNotEmpty) return;
    _board[index] = _turn;
    if (_finishRoundIfNeeded()) return;

    if (_isAi) {
      _board[_bestMove(opponentMark)] = opponentMark;
      if (_finishRoundIfNeeded()) return;
    } else {
      _turn = _otherMark(_turn);
    }
    emit(TicTacToeMove());
  }

  bool _finishRoundIfNeeded() {
    final winner = _winner();
    if (winner.isNotEmpty) {
      gameEnd = true;
      if (winner == playerMark) {
        playerScore++;
        emit(TicTacToePlayerWon());
      } else {
        opponentScore++;
        emit(TicTacToeOpponentWon());
      }
    } else if (!_board.contains('')) {
      gameEnd = true;
      emit(TicTacToeDraw());
    }
    return gameEnd;
  }

  int _bestMove(String aiMark) {
    var bestMove = -1;
    var bestValue = -100;
    for (var i = 0; i < _board.length; i++) {
      if (_board[i].isNotEmpty) continue;
      _board[i] = aiMark;
      final value = _minimax(aiMark, _otherMark(aiMark), 0);
      _board[i] = '';
      if (value > bestValue) {
        bestValue = value;
        bestMove = i;
      }
    }
    return bestMove;
  }

  int _minimax(String aiMark, String turn, int depth) {
    final winner = _winner();
    if (winner == aiMark) return 10 - depth;
    if (winner.isNotEmpty) return depth - 10;
    if (!_board.contains('')) return 0;

    final maximizing = turn == aiMark;
    var best = maximizing ? -100 : 100;
    for (var i = 0; i < _board.length; i++) {
      if (_board[i].isNotEmpty) continue;
      _board[i] = turn;
      final value = _minimax(aiMark, _otherMark(turn), depth + 1);
      _board[i] = '';
      best = maximizing ? max(best, value) : min(best, value);
    }
    return best;
  }

  String _winner() {
    for (final [a, b, c] in _winningLines) {
      final mark = _board[a];
      if (mark.isNotEmpty && mark == _board[b] && mark == _board[c]) {
        return mark;
      }
    }
    return '';
  }
}

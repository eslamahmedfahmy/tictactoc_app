import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
part 'tic_tac_toe_state.dart';

class TicTacToeCubit extends Cubit<TicTacToeState> {
  TicTacToeCubit() : super(TicTacToeInitial());
  static TicTacToeCubit get(context) => BlocProvider.of(context);
  int scourX = 0;
  int scourY = 0;
  late String currentPlayer;
  String? sacendryPlayer;
  String? frindPlayer;
  bool gameEnd = false;

  List<String> board = ['', '', '', '', '', '', '', '', ''];
  List<List<int>> winner = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6]
  ];
  changeTurn() {
    if (currentPlayer == 'X') {
      sacendryPlayer = 'O';
    } else {
      sacendryPlayer = 'X';
    }
  }

  checkWinner() {
    for (var x in winner) {
      String pos1 = board[x[0]];
      String pos2 = board[x[1]];
      String pos3 = board[x[2]];
      if (pos1 == pos2 && pos2 == pos3 && pos1.isNotEmpty) {
        gameEnd = true;
        if (pos2 == currentPlayer) {
          scourX++;
          emit(TicTacToePlayerX());
        } else {
          scourY++;
          emit(TicTacToePlayerY());
        }
        return 0;
      }
    }
    if (!board.contains('')) {
      gameEnd = true;
      emit(TicTacToeGameEnd());
    }
  }

  restartGame(String current) {
    board = ['', '', '', '', '', '', '', '', ''];
    gameEnd = false;
    currentPlayer = current;
  }

//************************************ */
  int minimax(bool isMaximizing, int depth) {
    final winner = getWinner();
    if (winner == 'X') {
      return 10 - depth;
    } else if (winner == 'O') {
      return depth - 10;
    } else if (winner == '' && isBoardFull()) {
      return 0;
    }

    if (isMaximizing) {
      int best = -1000;
      for (int i = 0; i < 9; i++) {
        if (board[i] == '') {
          board[i] = 'X';
          best = max(best, minimax(false, depth + 1));
          board[i] = '';
        }
      }
      return best;
    } else {
      int best = 1000;
      for (int i = 0; i < 9; i++) {
        if (board[i] == '') {
          board[i] = 'O';
          best = min(best, minimax(true, depth + 1));
          board[i] = '';
        }
      }
      return best;
    }
  }

  int getBestMove() {
    int bestMove = -1;
    int bestValue = -1000;
    for (int i = 0; i < 9; i++) {
      if (board[i] == '') {
        board[i] = 'X';
        int moveValue = minimax(false, 0);
        board[i] = '';
        if (moveValue > bestValue) {
          bestValue = moveValue;
          bestMove = i;
        }
      }
    }
    return bestMove;
  }

  String getWinner() {
    List<List<int>> winConditions = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6]
    ];

    for (var condition in winConditions) {
      if (board[condition[0]] != '' &&
          board[condition[0]] == board[condition[1]] &&
          board[condition[1]] == board[condition[2]]) {
        return board[condition[0]];
      }
    }

    return '';
  }

  bool isBoardFull() {
    return !board.contains('');
  }
}
part of 'tic_tac_toe_cubit.dart';

@immutable
abstract class TicTacToeState {}

class TicTacToeInitial extends TicTacToeState {}

class TicTacToeMove extends TicTacToeState {}

class TicTacToePlayerWon extends TicTacToeState {}

class TicTacToeOpponentWon extends TicTacToeState {}

class TicTacToeDraw extends TicTacToeState {}

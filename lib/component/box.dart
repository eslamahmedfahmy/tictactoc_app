import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tictactoc_app/bloc/tic_tac_toe/tic_tac_toe_cubit.dart';
import 'package:tictactoc_app/component/icon_commponent.dart';

class BoxCommponent extends StatelessWidget {
  const BoxCommponent({
    super.key,
    required this.isAi,
  });
  final bool isAi;

  void _showResult(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: Colors.green,
      content: Text(message, textAlign: TextAlign.center),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TicTacToeCubit, TicTacToeState>(
      listener: (context, state) {
        if (state is TicTacToePlayerWon) {
          _showResult(context, 'You win!');
        } else if (state is TicTacToeOpponentWon) {
          _showResult(context, isAi ? 'Computer wins!' : 'Your friend wins!');
        } else if (state is TicTacToeDraw) {
          _showResult(context, 'Draw!');
        }
      },
      builder: (context, state) {
        final cubit = context.read<TicTacToeCubit>();
        final board = cubit.board;
        return Container(
          decoration: BoxDecoration(
              color: const Color(0xfffdfdfd),
              borderRadius: BorderRadius.circular(22)),
          height: MediaQuery.of(context).size.height / 2,
          width: MediaQuery.of(context).size.height / 2,
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3),
            itemCount: 9,
            itemBuilder: (context, index) {
              return Center(
                child: GestureDetector(
                  onTap: () => cubit.play(index),
                  child: Container(
                    decoration: BoxDecoration(
                        color: board[index].isEmpty
                            ? Colors.black26
                            : Colors.orange),
                    margin: const EdgeInsets.all(8),
                    child: Center(
                      child: board[index].isEmpty
                          ? const Text('')
                          : board[index] == 'X'
                              ? const IconCommponent(
                                  image: AssetImage('assets/x.png'),
                                  color: Colors.orange)
                              : const IconCommponent(
                                  image: AssetImage('assets/o.png'),
                                  color: Colors.blue),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

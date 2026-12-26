import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tictactoc_app/bloc/tic_tac_toe/tic_tac_toe_cubit.dart';

class AppBarComponent extends StatelessWidget {
  const AppBarComponent({super.key, required this.isAi});

  final bool isAi;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<TicTacToeCubit>();
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child:
                Text('You (${cubit.playerMark})', style: textTheme.titleMedium),
          ),
        ),
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text('${cubit.playerScore} - ${cubit.opponentScore}',
                style: textTheme.headlineSmall),
          ),
        ),
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerRight,
            child: Text(isAi ? 'Computer' : 'Friend',
                style: textTheme.titleMedium),
          ),
        ),
      ],
    );
  }
}

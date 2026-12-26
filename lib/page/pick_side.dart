import 'package:material_ui/material_ui.dart';
import 'package:tictactoc_app/component/button_commponent.dart';
import 'package:tictactoc_app/page/game_screen.dart';

class PickSide extends StatefulWidget {
  const PickSide({super.key, required this.isAi});

  final bool isAi;
  @override
  State<PickSide> createState() => _PickSideState();
}

class _PickSideState extends State<PickSide> {
  String currentPlayer = 'X';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Pick Your Side',
            style: TextStyle(fontSize: 23),
          ),
          const SizedBox(
            height: 20,
          ),
          Image.asset('assets/logo.png'),
          // RadioGroup owns the selected value now; the per-radio groupValue and
          // onChanged parameters are deprecated.
          RadioGroup<String>(
            groupValue: currentPlayer,
            onChanged: (value) {
              setState(() {
                if (value != null) currentPlayer = value;
              });
            },
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Radio<String>(value: 'X'),
                Radio<String>(value: 'O'),
              ],
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          ButtonCommponent(
            text: 'Continue',
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => GameScreen(
                      isAi: widget.isAi, currentPlayer: currentPlayer),
                ),
              );
            },
          )
        ],
      ),
    );
  }
}

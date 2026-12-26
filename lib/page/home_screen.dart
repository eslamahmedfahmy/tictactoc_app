import 'package:material_ui/material_ui.dart';
import 'package:tictactoc_app/component/button_commponent.dart';
import 'package:tictactoc_app/page/pick_side.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset('assets/logo.png'),
          ),
          const Text(
            'Choose your play mode',
            style: TextStyle(fontSize: 26),
          ),
          const SizedBox(
            height: 42,
          ),
          ButtonCommponent(
            text: 'Play the computer',
            onTap: () {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PickSide(isAi: true),
                  ));
            },
            buttonColor: Colors.blue,
            colorText: Colors.white,
          ),
          const SizedBox(
            height: 42,
          ),
          ButtonCommponent(
            text: 'Play a friend',
            onTap: () {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PickSide(isAi: false),
                  ));
            },
          )
        ],
      ),
    );
  }
}

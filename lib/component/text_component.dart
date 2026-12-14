import 'package:material_ui/material_ui.dart';

class TextComponent extends StatelessWidget {
  const TextComponent({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,style: const TextStyle(fontSize: 32),
    );
  }
}
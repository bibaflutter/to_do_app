import 'package:material_ui/material_ui.dart';

// ignore: must_be_immutable
class MyButton extends StatelessWidget {

  final String text;
  void Function()? onPressed;

  MyButton({
    super.key,
    required this.text,
    required this.onPressed,
    });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: Colors.yellow,
      child: Text(
        text,
      ),
    );
  }
}
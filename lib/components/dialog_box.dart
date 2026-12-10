import 'package:material_ui/material_ui.dart';
import 'package:to_do_app/components/my_button.dart';

// ignore: must_be_immutable
class DialogBox extends StatelessWidget {

  final controller;
  void Function() onSaved;
  void Function() onCancel;

  DialogBox({
    super.key,
    required this.controller,
    required this.onSaved,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow,
      // ignore: sized_box_for_whitespace
      content: Container(
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // get user input
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Add a new task',
              ),
            ),
            const SizedBox(height: 15),
            // buttons => save + content
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                //save button
                MyButton(
                  text: 'Save', 
                  onPressed: onSaved,
                ),
                const SizedBox(width: 8),
                // cancel button
                MyButton(
                  text: 'Cancel', 
                  onPressed: onCancel,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
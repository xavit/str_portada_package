import 'package:flutter/material.dart';
// Asegúrate de importar correctamente tu archivo InputWidget

class CustomButton extends StatefulWidget {
  final String text;

  final ValueChanged<String>? onSubmitted;
  final Function()? callback;

  const CustomButton({
    super.key,
    required this.text,
    this.onSubmitted,
    this.callback,
  });

  @override
  _BtnWidgetv2State createState() => _BtnWidgetv2State();
}

class _BtnWidgetv2State extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ElevatedButton(
        onPressed: widget.callback,
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith<Color>((
            Set<WidgetState> states,
          ) {
            if (states.contains(WidgetState.hovered)) {
              return Colors.white;
            } else {
              return Colors.blue[900]!;
            }
          }),
          foregroundColor: WidgetStateProperty.resolveWith<Color>((
            Set<WidgetState> states,
          ) {
            if (states.contains(WidgetState.hovered)) {
              return Colors.blue[900]!;
            } else {
              return Colors.white;
            }
          }),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
              side: BorderSide(color: Colors.blue[900]!),
            ),
          ),
        ),
        child: Text(widget.text),
      ),
    );
  }
}

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(body: CustomButton(text: '')),
    ),
  );
}

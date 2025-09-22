import 'package:flutter/material.dart';

class CustomEmailField extends StatelessWidget {
  final String labelText;
  final String? hintText;
  final TextEditingController? controller;

  const CustomEmailField({
    super.key,
    required this.labelText,
    this.hintText = '',
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20, right: 20),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          border: OutlineInputBorder(),
        ),
        validator: (value) {
          if (value!.isEmpty) {
            return "Este campo es obligatorio";
          }

          if (!value.contains("@")) {
            return "El correo electrónico debe tener un carácter '@'";
          }

          return null;
        },
      ),
    );
  }
}

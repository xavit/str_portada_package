import 'package:flutter/material.dart';

class CustomTextAreaField extends StatelessWidget {
  final String labelText;
  final String? hintText;
  final int? maxLength;
  final int? minLength;
  final int maxLines;
  final TextEditingController? controller;

  const CustomTextAreaField({
    super.key,
    required this.labelText,
    this.hintText = '',
    this.maxLines = 5,
    this.maxLength = 255,
    this.minLength = 0,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    ColorScheme colorScheme = Theme.of(context).colorScheme;

    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: TextInputType.text,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: colorScheme.onSurface),
        ),
      ),
      validator: (value) {
        if (value!.isEmpty) {
          return "Este campo es obligatorio";
        } else if (value.length > maxLength!) {
          return "La cadena debe tener una longitud máxima de $maxLength caracteres";
        } else if (value.length < 3) {
          return "La cadena debe tener al menos 3 caracteres";
        }
        return null;
      },
    );
  }
}

import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String labelText;
  final String? hintText;
  final int? maxLength;
  final int? minLength;
  final TextEditingController? controller;
  Function? validator;

  final String? helperText;

  final TextInputType? keyboardType;

  // Constructor

  CustomTextField({
    super.key,
    required this.labelText,
    this.hintText = '',
    this.maxLength = 30,
    this.minLength = 0,
    this.controller,
    this.validator,
    this.helperText = "",
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: TextFormField(
        keyboardType: keyboardType,
        controller: controller,
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          border: const OutlineInputBorder(),
          helperText: helperText,
        ),
        // Validar que la cadena no exceda la longitud máxima
        validator: validator as String? Function(String?)?,

        // validator: (value) {
        //   if (value!.isEmpty) {
        //     return "Este campo es obligatorio";
        //   }
        //   else if (value.length > maxLength!) {
        //     return "La cadena debe tener una longitud máxima de $maxLength caracteres";
        //   }
        //   else if (value.length < 3) {
        //     return "La cadena debe tener al menos 3 caracteres";
        //   }
        //   return null;
        // },
      ),
    );
  }
}

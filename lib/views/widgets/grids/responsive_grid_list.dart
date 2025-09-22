import 'package:flutter/material.dart';
import 'package:str_portada_package/views/widgets/cards/card_logo.dart';

class ResponsiveGridList extends StatelessWidget {
  double spacing;
  double runSpacing;
  List<Map<String, dynamic>> data;
  ResponsiveGridList({
    super.key,
    this.spacing = 20,
    this.runSpacing = 20,
    this.data = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: [
        ...data.map((h) {
          return CardLogo(
            titulo: h['titulo'],
            descripcion: h['descripcion'],
            icono: h['icono'],
          );
        }),
      ],
    );
  }
}

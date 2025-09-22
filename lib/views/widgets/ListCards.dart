import 'package:flutter/material.dart';
import 'package:str_portada_package/views/widgets/cards/CardList.dart';

class ListCards extends StatelessWidget {
  List<Map<String, dynamic>> items;
  ListCards({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...items.map(
          (e) => CardList(
            titulo: e['titulo'],
            descripcion: e['descripcion'],
            modalidad: e['modalidad'],
            onPressed: e['detalle'],
          ),
        ),
      ],
    );
  }
}

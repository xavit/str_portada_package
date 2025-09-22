import 'package:flutter/material.dart';

class CardList extends StatelessWidget {
  String? titulo;
  String? descripcion;
  String? modalidad;
  Function()? onPressed;

  CardList({
    super.key,
    required this.titulo,
    required this.descripcion,
    required this.modalidad,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 12),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.folder_open, color: colorScheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    titulo!,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Chip(
                  label: Text(modalidad!),
                  backgroundColor: colorScheme.secondary.withOpacity(0.1),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(descripcion!, style: textTheme.bodyMedium),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onPressed,
                icon: const Icon(Icons.info_outline),
                label: const Text('Ver detalles'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../models/cursos.dart';

class TarjetasCurso extends StatelessWidget {
  final bool esFavorito;
  final Cursos curso;
  final VoidCallback alCambiarFavorito;

  const TarjetasCurso({
    super.key,
    required this.curso,
    required this.esFavorito,
    required this.alCambiarFavorito,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    curso.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    esFavorito ? Icons.favorite : Icons.favorite_border,
                    color: esFavorito ? Colors.red : Colors.grey,
                  ),
                  tooltip: esFavorito
                      ? 'Quitar de favoritos'
                      : 'Agregar a favoritos',
                  onPressed: alCambiarFavorito,
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (curso.description.isNotEmpty) Text(curso.description),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.schedule, size: 18, color: Colors.indigo),
                const SizedBox(width: 8),
                Text('${curso.horas} horas'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

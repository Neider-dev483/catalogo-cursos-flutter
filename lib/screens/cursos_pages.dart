import 'package:flutter/material.dart';

import '../data/course_data.dart';

class CursoPage extends StatefulWidget {
  const CursoPage({super.key});

  @override
  State<CursoPage> createState() => _CursoPageState();
}

class _CursoPageState extends State<CursoPage> {
  List<Map<String, dynamic>> _cursos = <Map<String, dynamic>>[];
  bool _cargando = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _obtenerCursos();
  }

  Future<void> _obtenerCursos() async {
    try {
      final List<Map<String, dynamic>> resultado = await cargarCursos();
      if (!mounted) return;
      setState(() {
        _cursos = resultado;
        _cargando = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'No fue posible cargar los cursos.';
        _cargando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de cursos'),
        centerTitle: true,
      ),
      body: _construirContenido(),
    );
  }

  Widget _construirContenido() {
    if (_cargando) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Cargando cursos...'),
          ],
        ),
      );
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () {
                setState(() {
                  _cargando = true;
                  _error = null;
                });
                _obtenerCursos();
              },
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _cursos.length,
      itemBuilder: (context, index) {
        final Map<String, dynamic> curso = _cursos[index];
        final String nombre = curso['nombre'] as String;
        final String docente = curso['docente'] as String;
        final int duracion = curso['duracion'] as int;
        final String nivel = curso['nivel'] as String;

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nombre, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 10),
                Text('Docente: $docente'),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.schedule, size: 18),
                    const SizedBox(width: 6),
                    Text('$duracion horas'),
                    const Spacer(),
                    Chip(label: Text(nivel)),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

const Duration _tiempoCarga = Duration(seconds: 2);

final List<Map<String, dynamic>> cursosLocales = <Map<String, dynamic>>[
  <String, dynamic>{
    'nombre': 'Fundamentos de Flutter',
    'docente': 'Laura Gómez',
    'duracion': 12,
    'nivel': 'Principiante',
  },
  <String, dynamic>{
    'nombre': 'Arquitectura móvil limpia',
    'docente': 'Carlos Méndez',
    'duracion': 18,
    'nivel': 'Intermedio',
  },
  <String, dynamic>{
    'nombre': 'Dart y programación asíncrona',
    'docente': 'María Torres',
    'duracion': 10,
    'nivel': 'Intermedio',
  },
  <String, dynamic>{
    'nombre': 'Aplicaciones multiplataforma',
    'docente': 'Andrés Ruiz',
    'duracion': 24,
    'nivel': 'Avanzado',
  },
];

Future<List<Map<String, dynamic>>> cargarCursos() async {
  await Future<void>.delayed(_tiempoCarga);
  return List<Map<String, dynamic>>.from(cursosLocales);
}

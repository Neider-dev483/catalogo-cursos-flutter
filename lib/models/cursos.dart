class Cursos {
  final int id;
  final String name;
  final String description;
  final int horas;
  final String docente;
  final String nivel;

  Cursos({
    required this.id,
    required this.name,
    required this.horas,
    this.description = '',
    this.docente = '',
    this.nivel = '',
  });
}

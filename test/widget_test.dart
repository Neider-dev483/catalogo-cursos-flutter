import 'package:flutter_test/flutter_test.dart';

import 'package:primera_app_cursos/main.dart';

void main() {
  testWidgets('Muestra carga y luego el catálogo', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Catálogo de cursos'), findsOneWidget);
    expect(find.text('Cargando cursos...'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(find.text('Cargando cursos...'), findsNothing);
    expect(find.text('Fundamentos de Flutter'), findsOneWidget);
    expect(find.text('Aplicaciones multiplataforma'), findsOneWidget);
  });
}

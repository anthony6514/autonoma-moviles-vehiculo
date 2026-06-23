import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_aplicacion_13/main.dart';

void main() {
  testWidgets('WelcomeScreen muestra botones Login y Registro', (WidgetTester tester) async {
    // Construye la app
    await tester.pumpWidget(const AppFire());

    // Verifica que los botones de Login y Registro están presentes
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Registro'), findsOneWidget);
  });
}

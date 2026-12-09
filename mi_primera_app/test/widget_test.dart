import 'package:flutter_test/flutter_test.dart';
import 'package:mi_primera_app/main.dart' as app;

void main() {
  testWidgets('Virtuosa muestra su pantalla principal',
      (WidgetTester tester) async {
    app.main();

    await tester.pump();

    expect(find.text('VIRTUOSA'), findsOneWidget);
  });
}

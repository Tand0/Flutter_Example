import 'package:flutter_test/flutter_test.dart';

import 'package:hello_world/main.dart' as app;

void main() {
  testWidgets('Hello, world! is displayed', (WidgetTester tester) async {
    app.main();
    await tester.pump();

    expect(find.text('Hello, world!'), findsOneWidget);
  });
}

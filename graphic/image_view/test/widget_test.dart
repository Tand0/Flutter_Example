import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:image_view/main.dart' as app;

void main() {
  testWidgets('Sample list is displayed', (WidgetTester tester) async {
    app.main();
    await tester.pump();

    expect(find.text('Sample List'), findsOneWidget);
    expect(find.text('Image Web'), findsOneWidget);
    expect(find.text('Image Asset'), findsOneWidget);
    expect(find.text('Image Canvas'), findsOneWidget);
  });

  testWidgets('Image Asset page opens', (WidgetTester tester) async {
    app.main();
    await tester.pump();

    await tester.tap(find.text('Image Asset'));
    await tester.pumpAndSettle();

    expect(find.byType(Image), findsOneWidget);
  });
}

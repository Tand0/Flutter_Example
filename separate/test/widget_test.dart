import 'package:flutter_test/flutter_test.dart';

import 'package:separate/src/my_app.dart';

void main() {
  testWidgets('hello world is displayed', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('hello world'), findsOneWidget);
  });
}

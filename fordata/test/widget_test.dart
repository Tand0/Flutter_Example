// fordata の画面のテスト。
// Provider (RootData) の値が、タップで 1 ずつ増えて画面に表示されることを確かめる。

import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:fordata/src/my_app.dart';
import 'package:fordata/src/root_data.dart';

void main() {
  testWidgets('タップすると count が 1 増える', (WidgetTester tester) async {
    await tester.pumpWidget(ChangeNotifierProvider<RootData>(
      create: (context) => RootData(),
      child: const MyApp(),
    ));

    expect(find.text('count=0'), findsOneWidget);

    await tester.tap(find.text('count=0'));
    await tester.pump();

    expect(find.text('count=0'), findsNothing);
    expect(find.text('count=1'), findsOneWidget);
  });
}

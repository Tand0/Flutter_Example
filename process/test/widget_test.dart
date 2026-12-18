// process のテスト。
// MyProcess.executeProcess() で、ほかのプログラムを起動して終わりまで待てることを確かめる。
// (main() は Chrome を起動するので、ここでは dart --version を使う)

import 'package:flutter_test/flutter_test.dart';

import 'package:process/main.dart';

void main() {
  test('ほかのプログラムを起動して終わりまで待てる', () async {
    await expectLater(MyProcess().executeProcess('dart --version'), completes);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jalaku_app/main.dart';
import 'package:jalaku_app/screens/auth/auth_screen.dart';

void main() {
  testWidgets('App starts on the auth screen', (WidgetTester tester) async {
    // Widget tests block network access, so remote product images fail to
    // load. Ignore only those errors and let any other error fail the test.
    final originalOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exception is NetworkImageLoadException) return;
      originalOnError?.call(details);
    };
    addTearDown(() => FlutterError.onError = originalOnError);

    await tester.pumpWidget(const JalakuApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(AuthScreen), findsOneWidget);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yadea_mobile/features/onboarding/presentation/pages/welcome_page.dart';

void main() {
  testWidgets('WelcomePage shows headline, features and both actions', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: WelcomePage()));

    expect(find.text('Charging gratis untuk motor YADEA Anda'), findsOneWidget);
    expect(find.text('Pantau pengisian secara real-time'), findsOneWidget);
    expect(find.text('60 kWh'), findsOneWidget);
    expect(find.text('Buat akun'), findsOneWidget);
    expect(find.text('Sudah punya akun? Masuk'), findsOneWidget);
  });

  testWidgets('WelcomePage scrolls instead of overflowing on short screens', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: WelcomePage()));

    expect(tester.takeException(), isNull);
  });
}

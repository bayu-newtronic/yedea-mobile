import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yadea_mobile/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App opens on the Welcome page', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    dotenv.testLoad(
      fileInput: 'BASE_URL=https://jsonplaceholder.typicode.com',
    );
    SharedPreferences.setMockInitialValues({});
    final sharedPreferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(MyApp(sharedPreferences: sharedPreferences));
    await tester.pumpAndSettle();

    expect(find.text('Charging gratis untuk motor YADEA Anda'), findsOneWidget);
    expect(find.text('Buat akun'), findsOneWidget);
  });
}

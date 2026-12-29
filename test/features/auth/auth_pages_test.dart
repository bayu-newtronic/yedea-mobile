import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yadea_mobile/core/router/app_router.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/forgot_password_sent_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/login_locked_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/login_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/register_motor_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/register_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/register_status_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/register_verify_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/reset_password_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/reset_password_result_pages.dart';

/// Scrolls [text] into view first: the test font is wider than the real one,
/// so some pages are taller than the screen in tests.
Future<void> tapText(WidgetTester tester, String text) async {
  final finder = find.text(text, skipOffstage: false);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
}

void main() {
  void setScreen(WidgetTester tester, Size size) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  final pages = <String, (Widget, String)>{
    'A2 Registrasi': (const RegisterPage(), 'Buat akun'),
    'A3 Verifikasi OTP': (const RegisterVerifyPage(), 'Verifikasi email Anda'),
    'A4 Daftar motor': (const RegisterMotorPage(), 'Daftarkan motor YADEA'),
    'A5 Status': (const RegisterStatusPage(), 'Pendaftaran sedang direview'),
    'A6 Masuk': (const LoginPage(), 'Masuk dengan akun Google'),
    'A7 Masuk terkunci': (const LoginLockedPage(), 'Akun dikunci sementara'),
    'R1 Lupa password': (const ForgotPasswordPage(), 'Lupa password'),
    'R2 Cek email': (const ForgotPasswordSentPage(), 'Cek email Anda'),
    'R3 Password baru': (const ResetPasswordPage(), 'Buat password baru'),
    'R4 Berhasil': (const ResetPasswordSuccessPage(), 'Masuk sekarang'),
    'R5 Tautan tidak berlaku': (
      const ResetPasswordInvalidPage(),
      'Tautan tidak berlaku',
    ),
  };

  for (final MapEntry(key: name, value: (page, text)) in pages.entries) {
    for (final size in const [Size(390, 844), Size(320, 568)]) {
      testWidgets(
          '$name renders at ${size.width.toInt()}×'
          '${size.height.toInt()} without overflow', (tester) async {
        setScreen(tester, size);
        await tester.pumpWidget(MaterialApp(home: page));

        expect(tester.takeException(), isNull);
        expect(find.text(text, skipOffstage: false), findsWidgets);
      });
    }
  }

  testWidgets('Registration flow: welcome → A2 → A3 → A4 → A5', (tester) async {
    setScreen(tester, const Size(390, 844));
    AppRouter.router.go('/');
    await tester.pumpWidget(
      MaterialApp.router(routerConfig: AppRouter.router),
    );
    await tester.pumpAndSettle();

    await tapText(tester, 'Buat akun');
    await tester.pumpAndSettle();
    expect(find.text('1 · Data akun'), findsOneWidget);

    await tapText(tester, 'Daftar & kirim kode verifikasi');
    await tester.pumpAndSettle();
    expect(find.text('Verifikasi email Anda'), findsOneWidget);

    await tapText(tester, 'Verifikasi & lanjut');
    await tester.pumpAndSettle();
    expect(find.text('Daftarkan motor YADEA'), findsOneWidget);

    await tapText(tester, 'Kirim pendaftaran');
    await tester.pumpAndSettle();
    expect(find.text('Pendaftaran sedang direview'), findsOneWidget);
  });

  testWidgets('Forgot password flow: A6 → R1 → R2 → R3 → R4', (tester) async {
    setScreen(tester, const Size(390, 844));
    AppRouter.router.go('/login');
    await tester.pumpWidget(
      MaterialApp.router(routerConfig: AppRouter.router),
    );
    await tester.pumpAndSettle();

    await tapText(tester, 'Lupa password?');
    await tester.pumpAndSettle();
    await tapText(tester, 'Kirim tautan reset');
    await tester.pumpAndSettle();
    expect(find.text('Cek email Anda'), findsOneWidget);

    await tapText(tester, 'buka tautan dari email');
    await tester.pumpAndSettle();
    await tapText(tester, 'Simpan password baru');
    await tester.pumpAndSettle();
    expect(find.text('Password berhasil diubah'), findsOneWidget);
  });

  testWidgets('A2 disables sign-up until the terms are accepted', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    await tester.pumpWidget(const MaterialApp(home: RegisterPage()));

    ElevatedButton submit() => tester.widget<ElevatedButton>(
          find.widgetWithText(ElevatedButton, 'Daftar & kirim kode verifikasi',
              skipOffstage: false),
        );
    expect(submit().onPressed, isNotNull);

    await tester.tap(find.byType(Checkbox).last);
    await tester.pump();
    expect(submit().onPressed, isNull);
  });

  testWidgets('R3 checks the password rules as the user types', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    await tester.pumpWidget(const MaterialApp(home: ResetPasswordPage()));

    await tester.enterText(find.byType(TextField).first, 'abc');
    await tester.pump();

    final save = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Simpan password baru',
          skipOffstage: false),
    );
    expect(save.onPressed, isNull);
    expect(find.byIcon(Icons.circle_outlined), findsNWidgets(2));
  });
}

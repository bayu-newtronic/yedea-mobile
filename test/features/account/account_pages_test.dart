import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yadea_mobile/core/router/app_router.dart';
import 'package:yadea_mobile/features/account/presentation/pages/account_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/change_password_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/edit_profile_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/motor_detail_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/motor_unlinked_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/register_used_motor_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/unlink_motor_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/register_motor_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/registered_devices_page.dart';

void setScreen(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// Scrolls [finder] into view before tapping: the test font is wider than
/// the real one, so some pages are taller than the screen in tests.
Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Finder text(String value) => find.text(value, skipOffstage: false);

void main() {
  final pages = <String, (Widget, String)>{
    'B5 Akun': (const AccountPage(), 'Akun'),
    'B6 Ubah profil': (const EditProfilePage(), 'Simpan perubahan'),
    'B7 Ganti password': (const ChangePasswordPage(), 'Simpan password baru'),
    'B15 Detail motor': (const MotorDetailPage(), 'Lepas motor dari akun'),
    'B20 Perangkat': (const RegisteredDevicesPage(), 'Samsung Galaxy A54'),
    'B16 Lepas motor': (const UnlinkMotorPage(), 'Lepas motor dari akun?'),
    'B18 Motor dilepas': (const MotorUnlinkedPage(), 'Motor sudah dilepas'),
    'A10 VIN bekas': (
      const RegisterUsedMotorPage(),
      'Motor ini pernah terdaftar'
    ),
    'A4 Tambah motor': (
      const RegisterMotorPage(fromAccount: true),
      'Daftarkan motor YADEA',
    ),
  };

  for (final MapEntry(key: name, value: (page, label)) in pages.entries) {
    for (final size in const [Size(390, 844), Size(320, 568)]) {
      testWidgets(
          '$name renders at ${size.width.toInt()}×'
          '${size.height.toInt()} without overflow', (tester) async {
        setScreen(tester, size);
        await tester.pumpWidget(MaterialApp(home: page));

        expect(tester.takeException(), isNull);
        expect(text(label), findsWidgets);
      });
    }
  }

  testWidgets('Account flow: B1 → B5 → B6/B7/B15/B20 → B8 → A1', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    AppRouter.router.go('/home');
    await tester.pumpWidget(MaterialApp.router(routerConfig: AppRouter.router));
    await tester.pumpAndSettle();

    // Bottom-nav "Akun" tab opens B5.
    await tester.tap(find.text('Akun'));
    await tester.pumpAndSettle();
    expect(find.text('Data akun'.toUpperCase()), findsOneWidget);

    // B6 saves and returns to B5 with a confirmation.
    await tapVisible(tester, text('Ubah'));
    expect(find.text('Ubah profil'), findsOneWidget);
    await tapVisible(tester, text('Simpan perubahan'));
    expect(find.text('Profil diperbarui'), findsOneWidget);
    expect(find.text('Ubah profil'), findsNothing);

    // B7.
    await tapVisible(tester, text('Ganti password'));
    expect(find.text('Password lama'), findsOneWidget);
    await tapVisible(tester, text('Simpan password baru'));
    expect(find.text('Password berhasil diganti'), findsOneWidget);

    // B15 and back.
    await tapVisible(tester, text('Terhubung'));
    expect(find.text('Detail motor'), findsOneWidget);
    await tapVisible(tester, find.byTooltip('Kembali'));

    // B20: sign out the other device.
    await tapVisible(tester, text('2 dari maks. 2 terdaftar'));
    expect(find.text('Chrome · Windows'), findsOneWidget);
    await tapVisible(tester, text('Lepas'));
    expect(find.text('Keluarkan perangkat ini?'), findsOneWidget);
    await tapVisible(tester, find.text('Keluarkan'));
    expect(find.text('Chrome · Windows'), findsNothing);
    expect(find.text('Perangkat dikeluarkan dari akun'), findsOneWidget);
    await tapVisible(tester, find.byTooltip('Kembali'));
    // Let the snackbar time out: it sits over the "Keluar" row.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // B8: cancel keeps the user on B5, confirm goes to A1.
    await tapVisible(tester, text('Keluar'));
    expect(find.text('Keluar dari akun?'), findsOneWidget);
    await tapVisible(tester, find.text('Batal'));
    expect(find.text('Keluar dari akun?'), findsNothing);

    await tapVisible(tester, text('Keluar'));
    await tapVisible(tester, find.text('Keluar').last);
    expect(find.text('Keluar dari akun?'), findsNothing);
    expect(find.text('Ganti password'), findsNothing);
    expect(find.text('Buat akun'), findsOneWidget);
  });

  testWidgets('B7 requires a new password different from the old one', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    await tester.pumpWidget(const MaterialApp(home: ChangePasswordPage()));

    ElevatedButton save() => tester.widget(find.widgetWithText(
        ElevatedButton, 'Simpan password baru',
        skipOffstage: false));
    expect(save().onPressed, isNotNull);

    final fields = find.byType(TextField, skipOffstage: false);
    await tester.enterText(fields.at(1), 'rahasia123');
    await tester.enterText(fields.at(2), 'rahasia123');
    await tester.pump();
    expect(save().onPressed, isNull);
  });

  testWidgets('B6 disables saving when the name is empty', (tester) async {
    setScreen(tester, const Size(390, 844));
    await tester.pumpWidget(const MaterialApp(home: EditProfilePage()));

    ElevatedButton save() =>
        tester.widget(find.widgetWithText(ElevatedButton, 'Simpan perubahan',
            skipOffstage: false));
    expect(save().onPressed, isNotNull);

    await tester.enterText(find.byType(TextField).first, '  ');
    await tester.pump();
    expect(save().onPressed, isNull);
    expect(find.text('Nama wajib diisi'), findsOneWidget);
  });

  testWidgets('Unlink flow: B15 → B16 (→ B17) → B18 → A4 / A10', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    AppRouter.router.go('/account/motor');
    await tester.pumpWidget(MaterialApp.router(routerConfig: AppRouter.router));
    await tester.pumpAndSettle();

    await tapVisible(tester, text('Lepas motor dari akun'));
    expect(find.text('Lepas motor dari akun?'), findsOneWidget);

    // "Lepas motor" needs the password.
    ElevatedButton unlink() => tester.widget(find
        .widgetWithText(ElevatedButton, 'Lepas motor', skipOffstage: false));
    await tester.enterText(find.byType(TextField), '');
    await tester.pump();
    expect(unlink().onPressed, isNull);
    await tester.enterText(find.byType(TextField), 'rahasia123');
    await tester.pump();
    expect(unlink().onPressed, isNotNull);

    // B17: an active session blocks the unlink.
    await tapVisible(tester, text('masih ada sesi aktif'));
    expect(find.text('Motor sedang charging'), findsOneWidget);
    await tapVisible(tester, find.text('Tutup'));
    expect(find.text('Motor sedang charging'), findsNothing);

    await tapVisible(tester, text('Lepas motor'));
    expect(find.text('Motor sudah dilepas'), findsOneWidget);
    expect(find.text('UNLINKED'), findsOneWidget);
    expect(find.byTooltip('Kembali'), findsNothing);

    // "Daftarkan motor lain" opens A4 without the sign-up step label.
    await tapVisible(tester, text('Daftarkan motor lain'));
    expect(find.text('Daftarkan motor YADEA'), findsOneWidget);
    expect(find.text('Langkah 3 dari 3'), findsNothing);
    await tapVisible(tester, find.byTooltip('Kembali'));

    // A10 (debug demo link) → A5.
    await tapVisible(tester, text('pemilik baru daftarkan VIN bekas'));
    expect(find.text('Motor ini pernah terdaftar'), findsOneWidget);
    await tapVisible(tester, text('Kirim pendaftaran'));
    expect(find.text('Pendaftaran sedang direview'), findsOneWidget);
  });

  testWidgets('B5 "+ Tambah" opens A4 and B18 can go back home', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    AppRouter.router.go('/account');
    await tester.pumpWidget(MaterialApp.router(routerConfig: AppRouter.router));
    await tester.pumpAndSettle();

    await tapVisible(tester, text('+ Tambah'));
    expect(find.text('Daftarkan motor YADEA'), findsOneWidget);
    expect(find.text('Lewati, jadi non-member'), findsNothing);
    await tapVisible(tester, find.byTooltip('Kembali'));
    expect(text('DATA AKUN'), findsOneWidget);
    expect(find.text('Daftarkan motor YADEA'), findsNothing);

    AppRouter.router.go('/account/motor/unlinked');
    await tester.pumpAndSettle();
    await tapVisible(tester, text('Kembali ke Beranda'));
    expect(find.text('Kuota gratis bulan ini'), findsOneWidget);
  });
}

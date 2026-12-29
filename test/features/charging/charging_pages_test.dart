import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yadea_mobile/core/router/app_router.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/active_session_page.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/home_page.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/manual_code_page.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/scan_qr_page.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/session_finished_page.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/session_history_page.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/start_session_page.dart';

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

void main() {
  final pages = <String, (Widget, String)>{
    'B1 Beranda': (const HomePage(), 'Kuota gratis bulan ini'),
    'B2-0 Scan QR': (const ScanQrPage(), 'Ketik kode manual'),
    'B2-1 Kode manual': (const ManualCodePage(), 'Ketik kode titik'),
    'B2 Mulai sesi': (const StartSessionPage(), 'Mulai charging'),
    'B3 Sesi berjalan': (const ActiveSessionPage(), 'Sedang mengisi'),
    'B3c Sesi selesai': (const SessionFinishedPage(), 'Charging selesai'),
    'B19 Riwayat': (const SessionHistoryPage(), 'Riwayat sesi'),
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

  testWidgets('Charging flow: B1 → B2-0 → B2-1 → B2 → B3 → B3a → B3c → B19', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    AppRouter.router.go('/home');
    await tester.pumpWidget(MaterialApp.router(routerConfig: AppRouter.router));
    await tester.pumpAndSettle();

    await tapVisible(
        tester, find.text('Scan QR titik charging', skipOffstage: false));
    expect(
        find.text('Arahkan kamera ke stiker QR di titik charging. '
            'QR akan terbaca otomatis.'),
        findsOneWidget);

    await tapVisible(
        tester, find.text('Ketik kode manual', skipOffstage: false));
    await tapVisible(tester, find.text('Lanjut', skipOffstage: false));
    expect(find.text('Plafon sesi gratis'), findsOneWidget);

    await tapVisible(tester, find.text('Mulai charging', skipOffstage: false));
    expect(find.text('Sedang mengisi'), findsOneWidget);

    await tapVisible(
        tester, find.text('Hentikan charging', skipOffstage: false));
    expect(find.text('Hentikan charging?'), findsOneWidget);

    // Keep charging closes the sheet only.
    await tapVisible(
        tester, find.text('Lanjutkan charging', skipOffstage: false));
    expect(find.text('Hentikan charging?'), findsNothing);
    expect(find.text('Sedang mengisi'), findsOneWidget);

    await tapVisible(
        tester, find.text('Hentikan charging', skipOffstage: false));
    await tapVisible(
        tester, find.text('Hentikan charging', skipOffstage: false).last);
    expect(find.text('Charging selesai'), findsOneWidget);

    await tapVisible(
        tester, find.text('Lihat riwayat sesi', skipOffstage: false));
    expect(find.text('Dealer Cibubur · C-01'), findsOneWidget);
  });

  testWidgets('B2-1 only enables "Lanjut" for a well-formed code', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    await tester.pumpWidget(const MaterialApp(home: ManualCodePage()));

    ElevatedButton next() => tester.widget(
        find.widgetWithText(ElevatedButton, 'Lanjut', skipOffstage: false));
    expect(next().onPressed, isNotNull);
    expect(find.text('Format dan angka cek benar'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'bks-b0');
    await tester.pump();
    expect(next().onPressed, isNull);
    expect(find.text('BKS-B0'), findsOneWidget, reason: 'input is uppercased');
  });

  testWidgets('B19 shows an empty state for a month without sessions', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    await tester.pumpWidget(const MaterialApp(home: SessionHistoryPage()));

    await tester.tap(find.text('Des 2026'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nov 2026').last);
    await tester.pumpAndSettle();

    expect(find.text('Belum ada sesi charging'), findsOneWidget);
    expect(find.text('NOVEMBER 2026'), findsOneWidget);
  });

  test('Greeting follows the time of day', () {
    expect(HomePage.greetingFor(DateTime(2026, 1, 1, 8)), 'Selamat pagi,');
    expect(HomePage.greetingFor(DateTime(2026, 1, 1, 13)), 'Selamat siang,');
    expect(HomePage.greetingFor(DateTime(2026, 1, 1, 16)), 'Selamat sore,');
    expect(HomePage.greetingFor(DateTime(2026, 1, 1, 20)), 'Selamat malam,');
  });
}

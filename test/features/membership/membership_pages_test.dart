import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yadea_mobile/core/router/app_router.dart';
import 'package:yadea_mobile/features/account/presentation/pages/account_page.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/home_page.dart';
import 'package:yadea_mobile/features/membership/presentation/membership_dummy_data.dart';
import 'package:yadea_mobile/features/membership/presentation/pages/notifications_page.dart';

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

Future<void> openRouter(WidgetTester tester, String location) async {
  setScreen(tester, const Size(390, 844));
  AppRouter.router.go(location);
  await tester.pumpWidget(MaterialApp.router(routerConfig: AppRouter.router));
  await tester.pumpAndSettle();
}

void main() {
  final pages = <String, (Widget, String)>{
    'B9 Beranda H-30': (
      const HomePage(status: MembershipStatus.expiring30),
      'Membership berakhir dalam 30 hari',
    ),
    'B10 Beranda H-7': (
      const HomePage(status: MembershipStatus.expiring7),
      'Membership berakhir 7 hari lagi',
    ),
    'B13 Beranda EXPIRED': (
      const HomePage(status: MembershipStatus.expired),
      'Membership Anda sudah berakhir',
    ),
    'B14 Beranda SUSPENDED': (
      const HomePage(status: MembershipStatus.suspended),
      'Membership dibekukan sementara',
    ),
    'B11 Notifikasi': (const NotificationsPage(), 'Notifikasi'),
    'B12 Akun H-7': (
      const AccountPage(status: MembershipStatus.expiring7),
      '7 hari lagi',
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

  test('MembershipStatus.fromQuery falls back to active', () {
    expect(MembershipStatus.fromQuery('expiring7'), MembershipStatus.expiring7);
    expect(MembershipStatus.fromQuery(null), MembershipStatus.active);
    expect(MembershipStatus.fromQuery('nope'), MembershipStatus.active);
  });

  testWidgets('B9 reminder can be dismissed; B10 cannot', (tester) async {
    await openRouter(tester, '/home?status=expiring30');
    expect(find.text('Hendra Saputra'), findsOneWidget);

    await tapVisible(tester, find.byTooltip('Tutup pengingat'));
    expect(find.text('Membership berakhir dalam 30 hari'), findsNothing);
    expect(find.text('Pengingat disembunyikan'), findsOneWidget);

    AppRouter.router.go('/home?status=expiring7');
    await tester.pumpAndSettle();
    expect(find.text('Membership berakhir 7 hari lagi'), findsOneWidget);
    expect(find.byTooltip('Tutup pengingat'), findsNothing);
    expect(find.text('Berakhir 25 Des 2026'), findsOneWidget);
  });

  testWidgets('Reminder flow: B1 bell → B11 → B10 → B12', (tester) async {
    await openRouter(tester, '/home?status=expiring30');

    await tapVisible(tester, find.byTooltip('Notifikasi, 1 belum dibaca'));
    expect(find.text('HARI INI'), findsOneWidget);
    expect(find.text('SEBELUMNYA'), findsOneWidget);

    await tapVisible(tester, find.text('Membership berakhir 7 hari lagi'));
    expect(find.text('Hubungi dealer'), findsOneWidget);

    await tapVisible(tester, find.text('Lihat detail'));
    expect(find.text('7 hari lagi'), findsOneWidget);
    expect(find.text('Membership berakhir 25 Des 2026'), findsOneWidget);
    expect(text('hendra.s@email.com'), findsOneWidget);
  });

  testWidgets('B13 and B14 replace the scan button', (tester) async {
    await openRouter(tester, '/home?status=expired');
    expect(find.text('Tidak tersedia'), findsOneWidget);
    expect(find.text('30 Nov 2024 – 30 Nov 2026'), findsOneWidget);
    expect(text('Lihat lokasi dealer'), findsOneWidget);
    expect(text('Scan QR titik charging'), findsNothing);

    AppRouter.router.go('/home?status=suspended');
    await tester.pumpAndSettle();
    expect(find.text('Ditangguhkan'), findsOneWidget);
    final button = tester.widget<ElevatedButton>(find.widgetWithText(
        ElevatedButton, 'Charging gratis ditangguhkan',
        skipOffstage: false));
    expect(button.onPressed, isNull);
  });

  testWidgets('Plain B1 has no banner and no unread dot', (tester) async {
    await openRouter(tester, '/home');
    expect(find.byTooltip('Notifikasi'), findsOneWidget);
    expect(find.text('Membership berakhir dalam 30 hari'), findsNothing);
    expect(text('Scan QR titik charging'), findsOneWidget);
  });
}

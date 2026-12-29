import 'package:yadea_mobile/features/account/presentation/account_dummy_data.dart';

/// Membership state that drives the B1 Beranda banner/quota card and the
/// B5 Akun member card (YADEA-21).
enum MembershipStatus {
  /// B1 · normal.
  active,

  /// B9 · H-30 reminder (can be dismissed).
  expiring30,

  /// B10 · H-7 reminder (stays until the membership ends).
  expiring7,

  /// B13 · EXPIRED: free charging refused.
  expired,

  /// B14 · SUSPENDED: free charging refused until an admin restores it.
  suspended;

  /// Reads the `?status=` query of `/home` and `/account`; unknown or
  /// missing values mean [active].
  static MembershipStatus fromQuery(String? value) => values.firstWhere(
        (s) => s.name == value,
        orElse: () => active,
      );

  bool get isExpiring => this == expiring30 || this == expiring7;

  /// Free charging is still available.
  bool get canCharge => this != expired && this != suspended;

  MembershipProfile get profile => switch (this) {
        active || suspended => MembershipDummyData.rina,
        expiring30 || expiring7 => MembershipDummyData.hendra,
        expired => MembershipDummyData.dimas,
      };
}

/// The member shown for a [MembershipStatus]. The mockups use a different
/// person per state; the fields match the B1 and B5 screens.
class MembershipProfile {
  final String name;
  final String initials;
  final String phone;
  final String email;
  final String memberId;
  final String vinSuffix;
  final String validUntil;

  /// "30 Nov 2024 – 30 Nov 2026" (B13).
  final String period;

  const MembershipProfile({
    required this.name,
    required this.initials,
    required this.phone,
    required this.email,
    required this.memberId,
    required this.vinSuffix,
    required this.validUntil,
    this.period = '',
  });
}

class MembershipDummyData {
  MembershipDummyData._();

  static const MembershipProfile rina = MembershipProfile(
    name: AccountDummyData.fullName,
    initials: AccountDummyData.initials,
    phone: AccountDummyData.phone,
    email: AccountDummyData.email,
    memberId: AccountDummyData.memberId,
    vinSuffix: AccountDummyData.vinSuffix,
    validUntil: AccountDummyData.membershipValidUntil,
  );

  static const MembershipProfile hendra = MembershipProfile(
    name: 'Hendra Saputra',
    initials: 'HS',
    phone: '813 2200 4411',
    email: 'hendra.s@email.com',
    memberId: 'YDM-2024-000117',
    vinSuffix: '••• 0912',
    validUntil: '25 Des 2026',
  );

  static const MembershipProfile dimas = MembershipProfile(
    name: 'Dimas Ardiansyah',
    initials: 'DA',
    phone: '812 7788 1203',
    email: 'dimas.a@email.com',
    memberId: 'YDM-2024-000093',
    vinSuffix: '••• 0431',
    validUntil: '30 Nov 2026',
    period: '30 Nov 2024 – 30 Nov 2026',
  );

  /// B14 · when the review started.
  static const String suspendedSince = '16 Des 2026';

  /// B11 · Notifikasi.
  static const List<MemberNotification> todayNotifications = [
    MemberNotification(
      kind: NotificationKind.expiring7,
      title: 'Membership berakhir 7 hari lagi',
      body: 'Kuota gratis berhenti 25 Des 2026. Setelah itu charging gratis '
          'tidak tersedia.',
      time: '08:00',
      unread: true,
      opens: MembershipStatus.expiring7,
    ),
  ];

  static const List<MemberNotification> earlierNotifications = [
    MemberNotification(
      kind: NotificationKind.sessionFinished,
      title: 'Sesi charging selesai',
      body: 'Dealer Bekasi B-02 · 1,20 kWh · voucher member.',
      time: '17 Des, 10:34',
    ),
    MemberNotification(
      kind: NotificationKind.expiring30,
      title: 'Membership berakhir dalam 30 hari',
      body: 'Berlaku s.d. 25 Des 2026. Setelah itu kuota gratis berhenti.',
      time: '25 Nov, 08:00',
      opens: MembershipStatus.expiring30,
    ),
    MemberNotification(
      kind: NotificationKind.approved,
      title: 'Pendaftaran member disetujui',
      body: 'Kuota gratis 60 kWh/bulan aktif, berlaku 24 bulan sejak tanggal '
          'beli (25 Des 2024).',
      time: '25 Des 2024, 14:10',
    ),
  ];
}

enum NotificationKind { expiring7, expiring30, sessionFinished, approved }

class MemberNotification {
  final NotificationKind kind;
  final String title;
  final String body;
  final String time;
  final bool unread;

  /// The Beranda state the notification links to, if any.
  final MembershipStatus? opens;

  const MemberNotification({
    required this.kind,
    required this.title,
    required this.body,
    required this.time,
    this.unread = false,
    this.opens,
  });
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/charging/presentation/charging_dummy_data.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/charging_widgets.dart';
import 'package:yadea_mobile/features/membership/presentation/membership_dummy_data.dart';
import 'package:yadea_mobile/features/membership/presentation/widgets/membership_banner.dart';

/// B1 · Beranda member, plus its membership variants: B9 (H-30), B10 (H-7),
/// B13 (EXPIRED) and B14 (SUSPENDED), picked by [status].
class HomePage extends StatefulWidget {
  final MembershipStatus status;

  const HomePage({super.key, this.status = MembershipStatus.active});

  static String greetingFor(DateTime now) {
    final hour = now.hour;
    if (hour < 11) return 'Selamat pagi,';
    if (hour < 15) return 'Selamat siang,';
    if (hour < 18) return 'Selamat sore,';
    return 'Selamat malam,';
  }

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  /// The H-30 reminder can be closed; H-7 and later stay.
  bool _bannerDismissed = false;

  @override
  void didUpdateWidget(HomePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.status != widget.status) _bannerDismissed = false;
  }

  void _showStatus(MembershipStatus status) => context.goNamed(
        RouteNames.home,
        queryParameters: {
          if (status != MembershipStatus.active) 'status': status.name,
        },
      );

  // TODO: B21 · Detail lokasi (dealer contact).
  void _contactDealer() => showComingSoon(context, 'Kontak dealer');

  @override
  Widget build(BuildContext context) {
    final status = widget.status;
    final profile = status.profile;
    final showBanner = status != MembershipStatus.active && !_bannerDismissed;

    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const ChargingBottomNav(current: ChargingTab.home),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          children: [
            _Header(
              greeting: HomePage.greetingFor(DateTime.now()),
              name: profile.name,
              hasUnread: status != MembershipStatus.active,
              onNotifications: () =>
                  context.pushNamed(RouteNames.notifications),
            ),
            if (showBanner) ...[
              const SizedBox(height: 16),
              MembershipBanner(
                status: status,
                onDismiss: () {
                  setState(() => _bannerDismissed = true);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      const SnackBar(content: Text('Pengingat disembunyikan')),
                    );
                },
                onShowDetail: () => context.goNamed(
                  RouteNames.account,
                  queryParameters: {'status': status.name},
                ),
                onContactDealer: _contactDealer,
              ),
            ],
            const SizedBox(height: 16),
            status.canCharge
                ? _QuotaCard(status: status)
                : _InactiveQuotaCard(status: status),
            const SizedBox(height: 16),
            switch (status) {
              MembershipStatus.expired => AuthPrimaryButton(
                  label: 'Lihat lokasi dealer',
                  icon: Icons.storefront_outlined,
                  onPressed: _contactDealer,
                ),
              MembershipStatus.suspended => const AuthPrimaryButton(
                  label: 'Charging gratis ditangguhkan',
                  icon: Icons.qr_code_scanner_rounded,
                  onPressed: null,
                ),
              _ => AuthPrimaryButton(
                  label: 'Scan QR titik charging',
                  icon: Icons.qr_code_scanner_rounded,
                  onPressed: () => context.pushNamed(RouteNames.chargingScan),
                ),
            },
            const SizedBox(height: 16),
            _MotorCard(
              vinSuffix: profile.vinSuffix,
              onTap: () => context.pushNamed(RouteNames.accountMotor),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Titik charging terdekat',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink,
                    ),
                  ),
                ),
                AuthTextLink(
                  label: 'Lihat peta',
                  // TODO: B21 · Detail lokasi.
                  onTap: () => showComingSoon(context, 'Peta lokasi'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            for (final (i, station)
                in ChargingDummyData.nearbyStations.indexed) ...[
              if (i > 0) const SizedBox(height: 10),
              _StationCard(
                station: station,
                onTap: () => showComingSoon(context, 'Detail lokasi'),
              ),
            ],
            const SizedBox(height: 20),
            AuthDemoLinks(
              links: [
                for (final (s, label) in const [
                  (MembershipStatus.active, 'aktif'),
                  (MembershipStatus.expiring30, 'H-30'),
                  (MembershipStatus.expiring7, 'H-7'),
                  (MembershipStatus.expired, 'berakhir'),
                  (MembershipStatus.suspended, 'dibekukan'),
                ])
                  if (s != status) (label: label, onTap: () => _showStatus(s)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String greeting;
  final String name;
  final bool hasUnread;
  final VoidCallback onNotifications;

  const _Header({
    required this.greeting,
    required this.name,
    required this.hasUnread,
    required this.onNotifications,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(
                greeting,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textMuted,
                ),
              ),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
        ),
        Tooltip(
          message: hasUnread ? 'Notifikasi, 1 belum dibaca' : 'Notifikasi',
          child: Material(
            color: AppColors.surface,
            shape: const CircleBorder(
              side: BorderSide(color: AppColors.border),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onNotifications,
              child: SizedBox(
                width: 44,
                height: 44,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Icon(
                      Icons.notifications_none_rounded,
                      size: 22,
                      color: AppColors.ink,
                    ),
                    if (hasUnread)
                      Positioned(
                        top: 9,
                        right: 10,
                        child: Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _QuotaCard extends StatelessWidget {
  final MembershipStatus status;

  const _QuotaCard({required this.status});

  @override
  Widget build(BuildContext context) {
    const left = ChargingDummyData.monthlyQuotaLeft;
    const total = ChargingDummyData.monthlyQuota;
    final validUntil = status.profile.validUntil;
    final nearEnd = status == MembershipStatus.expiring7;
    return DarkCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              const ChargingPill(
                label: 'Member aktif',
                icon: Icons.check_rounded,
                background: AppColors.accent,
                foreground: AppColors.ink,
              ),
              Text(
                nearEnd ? 'Berakhir $validUntil' : 'Berlaku s.d. $validUntil',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: status.isExpiring ? FontWeight.w600 : null,
                  color:
                      nearEnd ? AppColors.amberAccent : AppColors.onDarkMuted,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              const Text(
                'Kuota gratis bulan ini',
                style: TextStyle(fontSize: 12, color: AppColors.onDarkMuted),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: _formatKwh(left),
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w700,
                        height: 1,
                      ),
                    ),
                    TextSpan(
                      text: ' / ${_formatKwh(total)} kWh tersisa',
                      style: const TextStyle(
                        fontSize: 15,
                        color: AppColors.onDarkText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const QuotaBar(value: left / total),
          const Row(
            spacing: 10,
            children: [
              Expanded(
                child: _DarkTile(
                  label: 'Hari ini',
                  value: ChargingDummyData.todayUsage,
                ),
              ),
              Expanded(
                child: _DarkTile(
                  label: 'Sesi gratis hari ini',
                  value: ChargingDummyData.todaySessions,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 41.6 → "41,6", 60 → "60".
  static String _formatKwh(double value) => value == value.roundToDouble()
      ? value.toInt().toString()
      : value.toString().replaceAll('.', ',');
}

/// Quota card when free charging is unavailable: B13 (EXPIRED) and B14
/// (SUSPENDED).
class _InactiveQuotaCard extends StatelessWidget {
  final MembershipStatus status;

  const _InactiveQuotaCard({required this.status});

  @override
  Widget build(BuildContext context) {
    final profile = status.profile;
    final suspended = status == MembershipStatus.suspended;
    return DarkCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              ChargingPill(
                label: suspended ? 'Dibekukan' : 'Membership berakhir',
                background: suspended ? AppColors.stop : AppColors.darkTrack,
                foreground: suspended ? Colors.white : AppColors.onDarkText,
              ),
              Text(
                'Sejak ${suspended ? MembershipDummyData.suspendedSince : profile.validUntil}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.onDarkMuted,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              const Text(
                'Kuota gratis',
                style: TextStyle(fontSize: 12, color: AppColors.onDarkMuted),
              ),
              Text(
                suspended ? 'Ditangguhkan' : 'Tidak tersedia',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.chevron,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.darkSurface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              spacing: 12,
              children: [
                const Text(
                  'Masa berlaku',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppColors.onDarkMuted,
                  ),
                ),
                Expanded(
                  child: Text(
                    suspended ? 's.d. ${profile.validUntil}' : profile.period,
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DarkTile extends StatelessWidget {
  final String label;
  final String value;

  const _DarkTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 2,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              color: AppColors.onDarkMuted,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _MotorCard extends StatelessWidget {
  final String vinSuffix;
  final VoidCallback onTap;

  const _MotorCard({required this.vinSuffix, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return _TappableCard(
      onTap: onTap,
      child: Row(
        spacing: 12,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.two_wheeler_rounded,
              size: 24,
              color: AppColors.primary,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                const Text(
                  'Motor terdaftar',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  'VIN $vinSuffix · ${ChargingDummyData.dealer}',
                  style: const TextStyle(
                      fontSize: 12.5, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          const Text(
            '${ChargingDummyData.motorCount} motor',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _StationCard extends StatelessWidget {
  final NearbyStation station;
  final VoidCallback onTap;

  const _StationCard({required this.station, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return _TappableCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: Text(
                  station.name,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
              ),
              Text(
                station.distance,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ChargingPill(
                label: '${station.available} dari ${station.total} tersedia',
                background: station.busy
                    ? AppColors.warningSoft
                    : AppColors.primarySoft,
                foreground:
                    station.busy ? AppColors.warning : AppColors.primary,
                radius: 6,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              ),
              Text(
                station.tariff,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TappableCard extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;

  const _TappableCard({required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.borderSoft),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.all(14), child: child),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/account/presentation/account_dummy_data.dart';
import 'package:yadea_mobile/features/account/presentation/widgets/account_widgets.dart';
import 'package:yadea_mobile/features/account/presentation/widgets/logout_sheet.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/charging_widgets.dart';
import 'package:yadea_mobile/features/membership/presentation/membership_dummy_data.dart';

/// B5 · Akun & profil (bottom-nav tab). With an expiring [status] this is
/// B12 · Akun — membership hampir berakhir.
class AccountPage extends StatefulWidget {
  final MembershipStatus status;

  const AccountPage({super.key, this.status = MembershipStatus.active});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  bool _pushNotifications = true;

  Future<void> _confirmLogout() async {
    final confirmed = await showLogoutSheet(context);
    if (confirmed != true || !mounted) return;
    // TODO: clear the session once auth is wired to the API.
    context.goNamed(RouteNames.welcome);
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.status.profile;
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar:
          const ChargingBottomNav(current: ChargingTab.account),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          children: [
            const Text(
              'Akun',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 14),
            _MemberCard(status: widget.status),
            const SizedBox(height: 14),
            AccountSectionHeader(
              title: 'Data akun',
              actionLabel: 'Ubah',
              onAction: () => context.pushNamed(RouteNames.accountEdit),
            ),
            const SizedBox(height: 14),
            AccountGroup(
              children: [
                AccountRow(
                  icon: Icons.person_outline_rounded,
                  label: 'Nama',
                  value: profile.name,
                ),
                AccountRow(
                  icon: Icons.smartphone_outlined,
                  label: 'Nomor HP',
                  value: '+62 ${profile.phone}',
                ),
                AccountRow(
                  icon: Icons.mail_outline_rounded,
                  label: 'Email',
                  value: profile.email,
                  trailing: ChargingPill(
                    label: 'Terverifikasi',
                    icon: Icons.check_rounded,
                    background: AppColors.successSoft,
                    foreground: AppColors.success,
                    fontSize: 11,
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  ),
                ),
                AccountRow(
                  icon: Icons.badge_outlined,
                  label: 'ID member',
                  value: profile.memberId,
                  caption: 'Dealer asal: ${AccountDummyData.dealer}',
                ),
              ],
            ),
            const SizedBox(height: 14),
            AccountSectionHeader(
              title: 'Motor terhubung',
              actionLabel: '+ Tambah',
              onAction: () => context.pushNamed(RouteNames.accountMotorAdd),
            ),
            const SizedBox(height: 14),
            AccountGroup(
              children: [
                AccountRow(
                  icon: Icons.two_wheeler_rounded,
                  label: 'YADEA · VIN ${profile.vinSuffix}',
                  value: 'Terhubung',
                  caption: 'Didaftarkan di ${AccountDummyData.dealer}',
                  trailing: const ChargingPill(
                    label: 'Aktif',
                    foreground: AppColors.voucherText,
                    fontSize: 11,
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  ),
                  onTap: () => context.pushNamed(RouteNames.accountMotor),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const AccountSectionHeader(title: 'Keamanan & pengaturan'),
            const SizedBox(height: 14),
            AccountGroup(
              children: [
                AccountRow(
                  icon: Icons.key_outlined,
                  label: 'Password',
                  value: 'Ganti password',
                  onTap: () => context.pushNamed(RouteNames.accountPassword),
                ),
                AccountRow(
                  icon: Icons.phone_android_outlined,
                  label: 'Perangkat',
                  value: '${AccountDummyData.devices.length} dari maks. '
                      '${AccountDummyData.maxDevices} terdaftar',
                  onTap: () => context.pushNamed(RouteNames.accountDevices),
                ),
                AccountRow(
                  icon: Icons.notifications_none_rounded,
                  value: 'Notifikasi push',
                  caption:
                      'Sesi selesai, hasil pendaftaran, pengingat membership',
                  trailing: Switch(
                    value: _pushNotifications,
                    activeTrackColor: AppColors.primary,
                    onChanged: (v) => setState(() => _pushNotifications = v),
                  ),
                ),
                AccountRow(
                  icon: Icons.logout_rounded,
                  value: 'Keluar',
                  color: AppColors.stop,
                  showChevron: false,
                  onTap: _confirmLogout,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Dark card with initials, name, tier and validity. In B12 (H-30/H-7) it
/// adds a "N hari lagi" pill and an amber end date.
class _MemberCard extends StatelessWidget {
  final MembershipStatus status;

  const _MemberCard({required this.status});

  @override
  Widget build(BuildContext context) {
    final profile = status.profile;
    final (String? badge, Color badgeBackground, Color badgeForeground) =
        switch (status) {
      MembershipStatus.expiring30 => (
          '30 hari lagi',
          AppColors.amberAccent,
          AppColors.ink,
        ),
      MembershipStatus.expiring7 => (
          '7 hari lagi',
          AppColors.amberAccent,
          AppColors.ink,
        ),
      MembershipStatus.expired => (
          'Berakhir',
          AppColors.darkTrack,
          AppColors.onDarkText,
        ),
      MembershipStatus.suspended => ('Dibekukan', AppColors.stop, Colors.white),
      MembershipStatus.active => (null, AppColors.accent, AppColors.ink),
    };
    final validity = switch (status) {
      MembershipStatus.active || MembershipStatus.suspended => null,
      _ => 'Membership berakhir ${profile.validUntil}',
    };

    return DarkCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        spacing: 14,
        children: [
          Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.accent,
              shape: BoxShape.circle,
            ),
            child: Text(
              profile.initials,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [
                Text(
                  profile.name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const ChargingPill(
                      label: AccountDummyData.tier,
                      background: AppColors.accent,
                      foreground: AppColors.ink,
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    ),
                    if (badge != null)
                      ChargingPill(
                        label: badge,
                        background: badgeBackground,
                        foreground: badgeForeground,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                      )
                    else
                      Text(
                        'Berlaku s.d. ${profile.validUntil}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.onDarkMuted,
                        ),
                      ),
                  ],
                ),
                if (validity != null)
                  Text(
                    validity,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: status.isExpiring
                          ? AppColors.amberAccent
                          : AppColors.onDarkMuted,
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

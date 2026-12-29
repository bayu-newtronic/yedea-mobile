import 'package:flutter/material.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/membership/presentation/membership_dummy_data.dart';

/// Status banner at the top of B1 for every [MembershipStatus] except
/// `active`: H-30 (B9, dismissible), H-7 (B10), EXPIRED (B13) and
/// SUSPENDED (B14).
class MembershipBanner extends StatelessWidget {
  final MembershipStatus status;
  final VoidCallback onShowDetail;
  final VoidCallback onContactDealer;

  /// Only used for the H-30 reminder.
  final VoidCallback? onDismiss;

  const MembershipBanner({
    super.key,
    required this.status,
    required this.onShowDetail,
    required this.onContactDealer,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final profile = status.profile;
    final style = switch (status) {
      MembershipStatus.expiring30 => (
          surface: AppColors.reminderSurface,
          border: AppColors.reminderBorder,
          iconBackground: AppColors.primarySoftAlt,
          icon: Icons.calendar_today_outlined,
          iconColor: AppColors.primary,
          title: AppColors.voucherText,
          body: AppColors.onPrimarySoft,
          link: AppColors.primary,
        ),
      MembershipStatus.expiring7 => (
          surface: AppColors.warningSoft,
          border: AppColors.amberBorder,
          iconBackground: AppColors.amberSoft,
          icon: Icons.warning_amber_rounded,
          iconColor: AppColors.amberStrong,
          title: AppColors.onAmber,
          body: AppColors.onAmber,
          link: AppColors.amberStrong,
        ),
      MembershipStatus.expired => (
          surface: AppColors.surface,
          border: AppColors.border,
          iconBackground: AppColors.prefixFill,
          icon: Icons.schedule_rounded,
          iconColor: AppColors.textMuted,
          title: AppColors.ink,
          body: AppColors.textMuted,
          link: AppColors.primary,
        ),
      MembershipStatus.suspended || MembershipStatus.active => (
          surface: AppColors.dangerSurface,
          border: AppColors.dangerBorder,
          iconBackground: AppColors.dangerSoft,
          icon: Icons.pause_circle_outline_rounded,
          iconColor: AppColors.danger,
          title: AppColors.dangerTitle,
          body: AppColors.onDangerSurface,
          link: AppColors.danger,
        ),
    };
    final (title, body) = switch (status) {
      MembershipStatus.expiring30 => (
          'Membership berakhir dalam 30 hari',
          'Berlaku s.d. ${profile.validUntil}. Setelah itu kuota gratis '
              'berhenti.',
        ),
      MembershipStatus.expiring7 => (
          'Membership berakhir 7 hari lagi',
          'Kuota gratis berhenti ${profile.validUntil}. Setelah itu charging '
              'gratis tidak tersedia.',
        ),
      MembershipStatus.expired => (
          'Membership Anda sudah berakhir',
          'Berakhir ${profile.validUntil}. Charging gratis tidak tersedia '
              'lagi. Charging berbayar tersedia setelah modul pembayaran '
              'aktif.',
        ),
      MembershipStatus.suspended || MembershipStatus.active => (
          'Membership dibekukan sementara',
          'Kami sedang meninjau aktivitas charging di akun ini. Selama '
              'ditinjau, charging gratis tidak bisa dipakai.',
        ),
    };
    final links = [
      if (status != MembershipStatus.expiring30)
        (
          status == MembershipStatus.suspended
              ? 'Hubungi Dealer Bekasi'
              : 'Hubungi dealer',
          onContactDealer,
        ),
      if (status.isExpiring) ('Lihat detail', onShowDetail),
    ];

    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: style.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: style.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: style.iconBackground,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(style.icon, size: 18, color: style.iconColor),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 3,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: style.title,
                        ),
                      ),
                      Text(
                        body,
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.45,
                          color: style.body,
                        ),
                      ),
                    ],
                  ),
                ),
                if (status == MembershipStatus.expiring30 && onDismiss != null)
                  SizedBox(
                    width: 32,
                    height: 32,
                    child: IconButton(
                      tooltip: 'Tutup pengingat',
                      padding: EdgeInsets.zero,
                      iconSize: 16,
                      color: style.body,
                      onPressed: onDismiss,
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 48),
              child: Wrap(
                spacing: 16,
                runSpacing: 4,
                children: [
                  for (final (label, onTap) in links)
                    InkWell(
                      onTap: onTap,
                      borderRadius: BorderRadius.circular(6),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 24),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Text(
                            label,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: style.link,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

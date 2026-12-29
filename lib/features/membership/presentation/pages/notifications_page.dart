import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/charging_widgets.dart';
import 'package:yadea_mobile/features/membership/presentation/membership_dummy_data.dart';

/// B11 · Notifikasi (pengingat membership, sesi, pendaftaran).
class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    void open(MemberNotification n) => context.goNamed(
          RouteNames.home,
          queryParameters: {'status': n.opens!.name},
        );

    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const ChargingBottomNav(current: ChargingTab.home),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          children: [
            const Row(
              spacing: 12,
              children: [
                AuthBackButton(fallbackRouteName: RouteNames.home),
                Expanded(
                  child: Text(
                    'Notifikasi',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                ),
              ],
            ),
            for (final (title, items) in const [
              ('Hari ini', MembershipDummyData.todayNotifications),
              ('Sebelumnya', MembershipDummyData.earlierNotifications),
            ]) ...[
              const SizedBox(height: 18),
              Text(
                title.toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.48,
                  color: AppColors.textMuted,
                ),
              ),
              for (final n in items) ...[
                const SizedBox(height: 12),
                _NotificationCard(
                  notification: n,
                  onTap: n.opens == null ? null : () => open(n),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final MemberNotification notification;
  final VoidCallback? onTap;

  const _NotificationCard({required this.notification, this.onTap});

  @override
  Widget build(BuildContext context) {
    final n = notification;
    final (icon, iconColor, iconBackground) = switch (n.kind) {
      NotificationKind.expiring7 => (
          Icons.warning_amber_rounded,
          AppColors.amberStrong,
          AppColors.amberSoft,
        ),
      NotificationKind.expiring30 => (
          Icons.calendar_today_outlined,
          AppColors.primary,
          AppColors.primarySoftAlt,
        ),
      NotificationKind.sessionFinished => (
          Icons.bolt_rounded,
          AppColors.primary,
          AppColors.primarySoft,
        ),
      NotificationKind.approved => (
          Icons.check_rounded,
          AppColors.success,
          AppColors.successSoft,
        ),
    };
    return Material(
      color: n.unread ? AppColors.reminderSurface : AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.borderSoft),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 18, color: iconColor),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 3,
                  children: [
                    Text(
                      n.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight:
                            n.unread ? FontWeight.w700 : FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      n.body,
                      style: const TextStyle(
                        fontSize: 12.5,
                        height: 1.45,
                        color: AppColors.textMuted,
                      ),
                    ),
                    Text(
                      n.time,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppColors.textSubtle,
                      ),
                    ),
                  ],
                ),
              ),
              Semantics(
                label: n.unread ? 'Belum dibaca' : null,
                child: Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.only(top: 6),
                  decoration: BoxDecoration(
                    color: n.unread ? AppColors.primary : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

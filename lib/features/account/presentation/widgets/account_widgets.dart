import 'package:flutter/material.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/account/presentation/account_dummy_data.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/charging_widgets.dart';

/// Shows a snackbar confirming that an action finished.
void showAccountMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// "DATA AKUN" uppercase section title with an optional link on the right.
class AccountSectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const AccountSectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.52,
              color: AppColors.textMuted,
            ),
          ),
        ),
        if (actionLabel != null && onAction != null)
          AuthTextLink(label: actionLabel!, onTap: onAction!),
      ],
    );
  }
}

/// White rounded card holding [AccountRow]s separated by hairlines.
class AccountGroup extends StatelessWidget {
  final List<Widget> children;

  const AccountGroup({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderSoft),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, child) in children.indexed) ...[
              if (i > 0) const Divider(height: 1, color: AppColors.divider),
              child,
            ],
          ],
        ),
      ),
    );
  }
}

/// One line of an [AccountGroup]: icon, optional small [label] above the
/// [value], optional [caption] below, then a [trailing] widget. Rows with
/// [onTap] get a chevron unless [showChevron] is false.
class AccountRow extends StatelessWidget {
  final IconData icon;
  final String? label;
  final String value;
  final String? caption;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showChevron;
  final Color color;

  const AccountRow({
    super.key,
    required this.icon,
    this.label,
    required this.value,
    this.caption,
    this.trailing,
    this.onTap,
    this.showChevron = true,
    this.color = AppColors.ink,
  });

  @override
  Widget build(BuildContext context) {
    final iconColor = color == AppColors.ink ? AppColors.textMuted : color;
    const small =
        TextStyle(fontSize: 12, height: 1.35, color: AppColors.textMuted);
    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 52),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Row(
          spacing: 12,
          children: [
            Icon(icon, size: 18, color: iconColor),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  if (label != null) Text(label!, style: small),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                  if (caption != null) Text(caption!, style: small),
                ],
              ),
            ),
            if (trailing != null) trailing!,
            if (onTap != null && showChevron)
              const Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: AppColors.chevron,
              ),
          ],
        ),
      ),
    );
    if (onTap == null) return row;
    return InkWell(onTap: onTap, child: row);
  }
}

/// The member's motor: icon, "YADEA · VIN ••• 4821", full VIN and an
/// ACTIVE / UNLINKED badge (B15, B16, B18).
class MotorSummaryCard extends StatelessWidget {
  final bool unlinked;

  const MotorSummaryCard({super.key, this.unlinked = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderSoft),
      ),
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
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  AccountDummyData.motorTitle,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  AccountDummyData.vin,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontFamily: 'monospace',
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          ChargingPill(
            label: unlinked ? 'UNLINKED' : 'ACTIVE',
            background: unlinked ? AppColors.prefixFill : AppColors.successSoft,
            foreground: unlinked ? AppColors.textMuted : AppColors.success,
            fontSize: 11,
            radius: 6,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          ),
        ],
      ),
    );
  }
}

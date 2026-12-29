import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';

/// Shows a "… belum tersedia" snackbar for actions whose screens aren't
/// built yet.
void showComingSoon(BuildContext context, String what) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('$what belum tersedia')));
}

enum ChargingTab { home, session, history, account }

/// Beranda / Sesi / Riwayat / Akun bar shown on the tab pages.
class ChargingBottomNav extends StatelessWidget {
  final ChargingTab current;

  const ChargingBottomNav({super.key, required this.current});

  void _onTap(BuildContext context, ChargingTab tab) {
    switch (tab) {
      case ChargingTab.home:
        context.goNamed(RouteNames.home);
      case ChargingTab.session:
        context.pushNamed(RouteNames.chargingSession);
      case ChargingTab.history:
        context.goNamed(RouteNames.history);
      case ChargingTab.account:
        context.goNamed(RouteNames.account);
    }
  }

  @override
  Widget build(BuildContext context) {
    const items = [
      (ChargingTab.home, Icons.home_outlined, 'Beranda'),
      (ChargingTab.session, Icons.bolt_outlined, 'Sesi'),
      (ChargingTab.history, Icons.history_rounded, 'Riwayat'),
      (ChargingTab.account, Icons.person_outline_rounded, 'Akun'),
    ];
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.borderSoft)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            children: [
              for (final (tab, icon, label) in items)
                Expanded(
                  child: _NavItem(
                    icon: icon,
                    label: label,
                    selected: tab == current,
                    onTap: () => _onTap(context, tab),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.textMuted;
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 4,
          children: [
            Icon(icon, size: 22, color: color),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: selected ? FontWeight.w600 : null,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Small rounded label, e.g. "Tersedia", "Voucher", "1 dari 3 tersedia".
class ChargingPill extends StatelessWidget {
  final String label;
  final Color background;
  final Color foreground;
  final IconData? icon;
  final bool dot;
  final double fontSize;
  final EdgeInsetsGeometry padding;
  final double radius;

  const ChargingPill({
    super.key,
    required this.label,
    this.background = AppColors.primarySoft,
    this.foreground = AppColors.primary,
    this.icon,
    this.dot = false,
    this.fontSize = 12,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    this.radius = 999,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          if (dot)
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.charging,
                shape: BoxShape.circle,
              ),
            ),
          if (icon != null) Icon(icon, size: fontSize + 2, color: foreground),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
                color: foreground,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Label/value rows separated by hairlines (session summaries).
class SummaryTable extends StatelessWidget {
  final List<(String, String)> rows;
  final Color background;
  final Color? borderColor;

  const SummaryTable({
    super.key,
    required this.rows,
    this.background = AppColors.surface,
    this.borderColor = AppColors.borderSoft,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(borderColor == null ? 14 : 16),
        border: borderColor == null ? null : Border.all(color: borderColor!),
      ),
      child: Column(
        children: [
          for (final (i, (label, value)) in rows.indexed)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                border: i == rows.length - 1
                    ? null
                    : const Border(
                        bottom: BorderSide(color: AppColors.divider),
                      ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 12,
                children: [
                  Flexible(
                    child: Text(
                      label,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      value,
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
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

/// Thin rounded progress bar used on the dark quota cards.
class QuotaBar extends StatelessWidget {
  final double value;

  const QuotaBar({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: LinearProgressIndicator(
        value: value.clamp(0, 1),
        minHeight: 8,
        backgroundColor: AppColors.darkTrack,
        color: AppColors.accent,
      ),
    );
  }
}

/// Dark rounded card (quota summary, energy delivered).
class DarkCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const DarkCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(20),
      ),
      child: DefaultTextStyle.merge(
        style: const TextStyle(color: Colors.white),
        child: child,
      ),
    );
  }
}

/// Red outlined / filled button for destructive actions (stop a session,
/// sign out, unlink a motor).
class StopButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool filled;
  final bool showIcon;
  final IconData icon;
  final double height;

  const StopButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.filled = false,
    this.showIcon = true,
    this.icon = Icons.stop_rounded,
    this.height = 56,
  });

  @override
  Widget build(BuildContext context) {
    final child = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 8,
      children: [
        if (showIcon) Icon(icon, size: 20),
        Flexible(child: Text(label, textAlign: TextAlign.center)),
      ],
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    );
    const textStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.w600);
    return SizedBox(
      height: height,
      child: filled
          ? ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.stop,
                disabledBackgroundColor: AppColors.disabledButton,
                disabledForegroundColor: AppColors.textMuted,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: shape,
                textStyle: textStyle,
              ),
              child: child,
            )
          : OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.surface,
                foregroundColor: AppColors.stop,
                side: const BorderSide(color: AppColors.stop, width: 1.5),
                shape: shape,
                textStyle: textStyle,
              ),
              child: child,
            ),
    );
  }
}

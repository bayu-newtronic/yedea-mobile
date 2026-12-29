import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';

/// Light page shell shared by the auth and charging screens. Children after
/// the first [Spacer] are pinned to the bottom of the screen; the page scrolls
/// instead of overflowing on short screens or when the keyboard is open.
///
/// Only the bottom group is measured with intrinsic sizes (needed to fill the
/// remaining space). The content above lays out normally, because intrinsic
/// heights under-report some layouts, e.g. wrapping text in a fixed-width box.
class AuthScaffold extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsets padding;
  final double spacing;

  const AuthScaffold({
    super.key,
    required this.children,
    this.padding = const EdgeInsets.fromLTRB(24, 20, 24, 28),
    this.spacing = 22,
  });

  @override
  Widget build(BuildContext context) {
    final split = children.indexWhere((child) => child is Spacer);
    final top = split == -1 ? children : children.sublist(0, split);
    final bottom = split == -1 ? const <Widget>[] : children.sublist(split + 1);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: padding.copyWith(bottom: 0),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: spacing,
                  children: top,
                ),
              ),
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: padding.copyWith(top: 0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: spacing,
                  children: [
                    // Same minimum gap the Spacer had (spacing on each side).
                    if (bottom.isNotEmpty) SizedBox(height: spacing),
                    ...bottom,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Round 44×44 back button. Pops when possible, otherwise goes to
/// [fallbackRouteName] (e.g. when the page was opened from a deep link).
class AuthBackButton extends StatelessWidget {
  final String fallbackRouteName;
  final String tooltip;

  const AuthBackButton({
    super.key,
    required this.fallbackRouteName,
    this.tooltip = 'Kembali',
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: AppColors.surface,
          shape: const CircleBorder(side: BorderSide(color: AppColors.border)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => context.canPop()
                ? context.pop()
                : context.goNamed(fallbackRouteName),
            child: const SizedBox(
              width: 44,
              height: 44,
              child: Icon(
                Icons.chevron_left_rounded,
                size: 26,
                color: AppColors.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Page title with an optional muted description below it.
class AuthHeading extends StatelessWidget {
  final String title;
  final String? subtitle;
  final InlineSpan? subtitleSpan;
  final double titleSize;
  final double subtitleSize;
  final CrossAxisAlignment alignment;

  const AuthHeading({
    super.key,
    required this.title,
    this.subtitle,
    this.subtitleSpan,
    this.titleSize = 28,
    this.subtitleSize = 14.5,
    this.alignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    final textAlign =
        alignment == CrossAxisAlignment.center ? TextAlign.center : null;
    final subtitleStyle = TextStyle(
      fontSize: subtitleSize,
      height: 1.5,
      color: AppColors.textMuted,
    );
    return Column(
      crossAxisAlignment: alignment,
      spacing: 8,
      children: [
        Text(
          title,
          textAlign: textAlign,
          style: TextStyle(
            fontSize: titleSize,
            fontWeight: FontWeight.w700,
            height: 1.15,
            color: AppColors.ink,
          ),
        ),
        if (subtitleSpan != null)
          Text.rich(subtitleSpan!, textAlign: textAlign, style: subtitleStyle)
        else if (subtitle != null)
          Text(subtitle!, textAlign: textAlign, style: subtitleStyle),
      ],
    );
  }
}

/// Bold span for highlighting a value (such as the email) inside a subtitle.
TextSpan authStrong(String text) => TextSpan(
      text: text,
      style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.ink),
    );

/// 72×72 round illustration icon used on status / result screens.
class AuthStatusIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color background;

  const AuthStatusIcon({
    super.key,
    required this.icon,
    required this.color,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      widthFactor: 1,
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(color: background, shape: BoxShape.circle),
        child: Icon(icon, size: 34, color: color),
      ),
    );
  }
}

/// White rounded card with a hairline border.
class AuthCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color borderColor;

  const AuthCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderColor = AppColors.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}

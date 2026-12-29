import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';

/// One piece of an [AuthLinkText]: plain text, or a link when [onTap] is set.
typedef AuthTextPart = ({String text, VoidCallback? onTap});

/// Paragraph mixing plain text and orange links, such as
/// "Sudah punya akun? **Masuk**".
class AuthLinkText extends StatefulWidget {
  final List<AuthTextPart> parts;
  final TextAlign textAlign;
  final double fontSize;
  final Color color;

  const AuthLinkText({
    super.key,
    required this.parts,
    this.textAlign = TextAlign.start,
    this.fontSize = 13,
    this.color = AppColors.textMuted,
  });

  /// Shorthand for the "Question? Link" footer centred under a form.
  factory AuthLinkText.footer({
    Key? key,
    required String prompt,
    required String link,
    required VoidCallback onTap,
  }) =>
      AuthLinkText(
        key: key,
        textAlign: TextAlign.center,
        parts: [
          (text: '$prompt ', onTap: null),
          (text: link, onTap: onTap),
        ],
      );

  @override
  State<AuthLinkText> createState() => _AuthLinkTextState();
}

class _AuthLinkTextState extends State<AuthLinkText> {
  /// One recognizer per part; null for plain-text parts.
  List<TapGestureRecognizer?> _recognizers = const [];

  @override
  void initState() {
    super.initState();
    _buildRecognizers();
  }

  @override
  void didUpdateWidget(AuthLinkText oldWidget) {
    super.didUpdateWidget(oldWidget);
    _disposeRecognizers();
    _buildRecognizers();
  }

  @override
  void dispose() {
    _disposeRecognizers();
    super.dispose();
  }

  void _buildRecognizers() {
    _recognizers = [
      for (final part in widget.parts)
        part.onTap == null
            ? null
            : (TapGestureRecognizer()..onTap = part.onTap),
    ];
  }

  void _disposeRecognizers() {
    for (final recognizer in _recognizers) {
      recognizer?.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          for (final (i, part) in widget.parts.indexed)
            if (part.onTap == null)
              TextSpan(text: part.text)
            else
              TextSpan(
                text: part.text,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
                recognizer: _recognizers[i],
              ),
        ],
      ),
      textAlign: widget.textAlign,
      style: TextStyle(
        fontSize: widget.fontSize,
        height: 1.45,
        color: widget.color,
      ),
    );
  }
}

/// Small orange text link (e.g. "Lupa password?", "Ubah").
class AuthTextLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final double fontSize;

  const AuthTextLink({
    super.key,
    required this.label,
    required this.onTap,
    this.fontSize = 13,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
        child: Text(
          label,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}

/// Icon + text banner. With a [background] it is a tinted box, without one
/// it is a plain muted hint line.
class AuthNotice extends StatelessWidget {
  final IconData icon;
  final String? text;
  final Widget? child;
  final Color? background;
  final Color iconColor;
  final Color textColor;

  const AuthNotice({
    super.key,
    required this.icon,
    this.text,
    this.child,
    this.background,
    this.iconColor = AppColors.textMuted,
    this.textColor = AppColors.textMuted,
  }) : assert(text != null || child != null);

  const AuthNotice.brand({
    super.key,
    required this.icon,
    this.text,
    this.child,
  })  : background = AppColors.primarySoft,
        iconColor = AppColors.primary,
        textColor = AppColors.onPrimarySoft;

  const AuthNotice.warning({
    super.key,
    required this.icon,
    this.text,
    this.child,
  })  : background = AppColors.warningSoft,
        iconColor = AppColors.warning,
        textColor = AppColors.onWarningSoft;

  @override
  Widget build(BuildContext context) {
    final content = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(icon, size: 18, color: iconColor),
        ),
        Expanded(
          child: child ??
              Text(
                text!,
                style: TextStyle(fontSize: 13, height: 1.45, color: textColor),
              ),
        ),
      ],
    );
    if (background == null) return content;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: content,
    );
  }
}

/// "Simulasi: …" row from the prototype, for jumping to alternate states
/// while the screens use dummy data. Only rendered in debug builds.
class AuthDemoLinks extends StatelessWidget {
  final List<({String label, VoidCallback onTap})> links;
  final Color labelColor;
  final Color linkColor;

  const AuthDemoLinks({
    super.key,
    required this.links,
    this.labelColor = AppColors.textSubtle,
    this.linkColor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) return const SizedBox.shrink();
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12,
      runSpacing: 4,
      children: [
        Text(
          'Simulasi:',
          style: TextStyle(fontSize: 12, color: labelColor),
        ),
        for (final link in links)
          GestureDetector(
            onTap: link.onTap,
            child: Text(
              link.label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: linkColor,
                decoration: TextDecoration.underline,
                decorationStyle: TextDecorationStyle.dotted,
                decorationColor: linkColor,
              ),
            ),
          ),
      ],
    );
  }
}

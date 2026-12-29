import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/auth_dummy_data.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text_field.dart';

/// R3 · Buat password baru (opened from the reset link).
class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  String _password = AuthDummyData.newPassword;
  String _confirmation = AuthDummyData.newPassword;

  @override
  Widget build(BuildContext context) {
    final rules = [
      (label: 'Minimal 8 karakter', met: _password.length >= 8),
      (label: 'Mengandung huruf', met: RegExp('[A-Za-z]').hasMatch(_password)),
      (label: 'Mengandung angka', met: RegExp('[0-9]').hasMatch(_password)),
    ];
    final matches = _confirmation.isNotEmpty && _confirmation == _password;
    final canSave = rules.every((r) => r.met) && matches;

    return AuthScaffold(
      children: [
        const AuthBackButton(
          fallbackRouteName: RouteNames.login,
          tooltip: 'Batal',
        ),
        AuthHeading(
          title: 'Buat password baru',
          subtitleSpan: TextSpan(
            children: [
              const TextSpan(text: 'Untuk akun '),
              authStrong(AuthDummyData.email),
              const TextSpan(text: '.'),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            AuthTextField(
              label: 'Password baru',
              initialValue: AuthDummyData.newPassword,
              prefixIcon: Icons.lock_outline_rounded,
              obscurable: true,
              textInputAction: TextInputAction.next,
              onChanged: (v) => setState(() => _password = v),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [
                for (final rule in rules)
                  _RuleRow(label: rule.label, met: rule.met),
              ],
            ),
            AuthTextField(
              label: 'Ulangi password baru',
              initialValue: AuthDummyData.newPassword,
              prefixIcon: Icons.lock_outline_rounded,
              obscurable: true,
              helperText: _confirmation.isNotEmpty && !matches
                  ? 'Password belum cocok'
                  : null,
              helperColor: AppColors.danger,
              onChanged: (v) => setState(() => _confirmation = v),
            ),
          ],
        ),
        AuthPrimaryButton(
          label: 'Simpan password baru',
          onPressed: canSave
              ? () => context.goNamed(RouteNames.resetPasswordSuccess)
              : null,
        ),
        const AuthNotice(
          icon: Icons.shield_outlined,
          text: 'Setelah disimpan, Anda akan dikeluarkan dari semua perangkat '
              'lain yang masih masuk ke akun ini.',
        ),
        const Spacer(),
      ],
    );
  }
}

class _RuleRow extends StatelessWidget {
  final String label;
  final bool met;

  const _RuleRow({required this.label, required this.met});

  @override
  Widget build(BuildContext context) {
    final color = met ? AppColors.success : AppColors.textMuted;
    return Row(
      spacing: 8,
      children: [
        Icon(
          met ? Icons.check_rounded : Icons.circle_outlined,
          size: 16,
          color: color,
        ),
        Text(label, style: TextStyle(fontSize: 12.5, color: color)),
      ],
    );
  }
}

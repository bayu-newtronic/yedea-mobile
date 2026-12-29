import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/account/presentation/account_dummy_data.dart';
import 'package:yadea_mobile/features/account/presentation/widgets/account_widgets.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text_field.dart';

/// B7 · Ganti password (needs the current password).
class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  String _current = AccountDummyData.currentPassword;
  String _password = AccountDummyData.newPassword;
  String _confirmation = AccountDummyData.newPassword;

  void _save() {
    // TODO: verify the current password and save through the API.
    showAccountMessage(context, 'Password berhasil diganti');
    if (context.canPop()) {
      context.pop();
    } else {
      context.goNamed(RouteNames.account);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rules = [
      (label: 'Minimal 8 karakter', met: _password.length >= 8),
      (
        label: 'Mengandung huruf dan angka',
        met: RegExp('[A-Za-z]').hasMatch(_password) &&
            RegExp('[0-9]').hasMatch(_password),
      ),
      (
        label: 'Berbeda dari password lama',
        met: _password.isNotEmpty && _password != _current,
      ),
    ];
    final matches = _confirmation.isNotEmpty && _confirmation == _password;
    final canSave = _current.isNotEmpty && rules.every((r) => r.met) && matches;

    return AuthScaffold(
      children: [
        const AuthBackButton(fallbackRouteName: RouteNames.account),
        const AuthHeading(
          title: 'Ganti password',
          subtitle: 'Masukkan password lama Anda untuk konfirmasi.',
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            AuthTextField(
              label: 'Password lama',
              labelTrailing: AuthTextLink(
                label: 'Lupa password?',
                onTap: () => context.pushNamed(RouteNames.forgotPassword),
              ),
              initialValue: AccountDummyData.currentPassword,
              prefixIcon: Icons.lock_outline_rounded,
              obscurable: true,
              textInputAction: TextInputAction.next,
              onChanged: (v) => setState(() => _current = v),
            ),
            AuthTextField(
              label: 'Password baru',
              initialValue: AccountDummyData.newPassword,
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
              initialValue: AccountDummyData.newPassword,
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
        const Spacer(),
        AuthPrimaryButton(
          label: 'Simpan password baru',
          onPressed: canSave ? _save : null,
        ),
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
        Flexible(
          child: Text(label, style: TextStyle(fontSize: 12.5, color: color)),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/auth_dummy_data.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text_field.dart';

/// A2 · Registrasi akun — step 1 of 3.
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String _password = AuthDummyData.password;
  String _confirmation = AuthDummyData.password;
  bool _isDealerBuyer = true;
  bool _acceptedTerms = true;

  @override
  Widget build(BuildContext context) {
    final matches = _confirmation.isNotEmpty && _confirmation == _password;
    final mismatch = _confirmation.isNotEmpty && !matches;

    return AuthScaffold(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
      spacing: 12,
      children: [
        const AuthBackButton(fallbackRouteName: RouteNames.welcome),
        const _StepProgress(current: 0),
        const AuthHeading(
          title: 'Buat akun',
          subtitle: 'Kami akan mengirim kode verifikasi ke email Anda.',
          titleSize: 26,
          subtitleSize: 14,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            const AuthTextField(
              label: 'Nama lengkap',
              initialValue: AuthDummyData.fullName,
              height: 44,
              radius: 12,
              textInputAction: TextInputAction.next,
            ),
            const AuthTextField(
              label: 'Email',
              initialValue: AuthDummyData.email,
              height: 44,
              radius: 12,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
            ),
            const AuthTextField(
              label: 'Nomor HP (WhatsApp)',
              initialValue: AuthDummyData.phone,
              prefixText: '+62',
              height: 44,
              radius: 12,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
            ),
            AuthTextField(
              label: 'Buat password',
              initialValue: AuthDummyData.password,
              obscurable: true,
              height: 44,
              radius: 12,
              helperText: 'Minimal 8 karakter, kombinasi huruf dan angka.',
              onChanged: (v) => setState(() => _password = v),
            ),
            AuthTextField(
              label: 'Ulangi password',
              initialValue: AuthDummyData.password,
              obscureText: true,
              height: 44,
              radius: 12,
              suffix: matches
                  ? const Padding(
                      padding: EdgeInsets.only(right: 9),
                      child: Icon(
                        Icons.check_rounded,
                        size: 18,
                        color: AppColors.success,
                      ),
                    )
                  : null,
              helperText: matches
                  ? 'Password cocok'
                  : mismatch
                      ? 'Password belum cocok'
                      : null,
              helperColor: matches ? AppColors.success : AppColors.danger,
              onChanged: (v) => setState(() => _confirmation = v),
            ),
          ],
        ),
        Column(
          spacing: 12,
          children: [
            _CheckboxRow(
              value: _isDealerBuyer,
              onChanged: (v) => setState(() => _isDealerBuyer = v),
              child: const Text(
                'Saya membeli motor YADEA di dealer ini dan ingin mendaftar '
                'sebagai member',
              ),
            ),
            _CheckboxRow(
              value: _acceptedTerms,
              onChanged: (v) => setState(() => _acceptedTerms = v),
              child: AuthLinkText(
                fontSize: 13.5,
                color: AppColors.ink,
                parts: [
                  (text: 'Saya menyetujui ', onTap: null),
                  // TODO: open the Terms of Service page.
                  (text: 'Syarat Layanan', onTap: () {}),
                  (text: ' dan ', onTap: null),
                  // TODO: open the Privacy Policy page.
                  (text: 'Kebijakan Privasi', onTap: () {}),
                ],
              ),
            ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            AuthPrimaryButton(
              label: 'Daftar & kirim kode verifikasi',
              height: 48,
              onPressed: _acceptedTerms
                  ? () => context.pushNamed(RouteNames.registerVerify)
                  : null,
            ),
            AuthOutlinedButton(
              label: 'Daftar dengan akun Google',
              height: 44,
              leading: const GoogleMark(),
              // TODO: Google sign-up, then A3d · OTP to the Google email.
              onPressed: _acceptedTerms
                  ? () => context.pushNamed(RouteNames.registerVerify)
                  : null,
            ),
            AuthLinkText.footer(
              prompt: 'Sudah punya akun?',
              link: 'Masuk',
              onTap: () => context.pushReplacementNamed(RouteNames.login),
            ),
          ],
        ),
      ],
    );
  }
}

/// Three-segment "1 · Data akun / 2 · Verifikasi / 3 · Motor" indicator.
class _StepProgress extends StatelessWidget {
  final int current;

  const _StepProgress({required this.current});

  static const List<String> _steps = ['Data akun', 'Verifikasi', 'Motor'];

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 6,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (i, step) in _steps.indexed)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [
                Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: i <= current ? AppColors.primary : AppColors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Text(
                  '${i + 1} · $step',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: i == current ? FontWeight.w600 : null,
                    color:
                        i == current ? AppColors.primary : AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _CheckboxRow extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget child;

  const _CheckboxRow({
    required this.value,
    required this.onChanged,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: Checkbox(
              value: value,
              onChanged: (v) => onChanged(v ?? false),
              activeColor: AppColors.primary,
              side: const BorderSide(color: AppColors.textMuted, width: 1.5),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Expanded(
            child: DefaultTextStyle.merge(
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.45,
                color: AppColors.ink,
              ),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}

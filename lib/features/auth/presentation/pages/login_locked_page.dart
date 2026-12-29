import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/auth_dummy_data.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/login_page.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text_field.dart';

/// A7 · Masuk — akun terkunci (5× password salah, 15 menit).
class LoginLockedPage extends StatelessWidget {
  /// Remaining lock time, as "m:ss".
  final String remaining;

  const LoginLockedPage({
    super.key,
    this.remaining = AuthDummyData.lockRemaining,
  });

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      spacing: 20,
      children: [
        const AuthBackButton(fallbackRouteName: RouteNames.welcome),
        const AuthHeading(title: 'Masuk', subtitle: LoginPage.subtitle),
        _LockedAlert(remaining: remaining),
        const Opacity(
          opacity: 0.55,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 14,
            children: [
              AuthTextField(
                label: 'Email',
                initialValue: AuthDummyData.email,
                prefixIcon: Icons.mail_outline_rounded,
                enabled: false,
              ),
              AuthTextField(
                label: 'Password',
                hint: '••••••••',
                prefixIcon: Icons.lock_outline_rounded,
                obscureText: true,
                enabled: false,
              ),
            ],
          ),
        ),
        AuthPrimaryButton(
          label: 'Masuk · tersedia dalam $remaining',
          onPressed: null,
        ),
        AuthNotice(
          icon: Icons.info_outline_rounded,
          child: AuthLinkText(
            parts: [
              (
                text: 'Lupa password? Atur ulang lewat email tanpa menunggu. ',
                onTap: null,
              ),
              (
                text: 'Atur ulang password',
                onTap: () => context.pushNamed(RouteNames.forgotPassword),
              ),
            ],
          ),
        ),
        const AuthOrDivider(),
        AuthOutlinedButton(
          label: 'Masuk dengan akun Google',
          leading: const Icon(
            Icons.person_outline_rounded,
            size: 18,
            color: AppColors.ink,
          ),
          // TODO: Google sign-in.
          onPressed: () => context.goNamed(RouteNames.home),
        ),
        const Spacer(),
        AuthLinkText.footer(
          prompt: 'Belum punya akun?',
          link: 'Daftar',
          onTap: () => context.pushReplacementNamed(RouteNames.register),
        ),
      ],
    );
  }
}

class _LockedAlert extends StatelessWidget {
  final String remaining;

  const _LockedAlert({required this.remaining});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.dangerSurface,
          border: Border.all(color: AppColors.dangerBorder),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: AppColors.dangerSoft,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lock_outline_rounded,
                    size: 20,
                    color: AppColors.danger,
                  ),
                ),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 4,
                    children: [
                      Text(
                        'Akun dikunci sementara',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.dangerTitle,
                        ),
                      ),
                      Text(
                        '5 kali password salah. Demi keamanan, masuk dengan '
                        'password dinonaktifkan selama 15 menit.',
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.45,
                          color: AppColors.onDangerSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: Border.all(color: AppColors.dangerBorder),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 12,
                children: [
                  const Flexible(
                    child: Text(
                      'Coba lagi dalam',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.onDangerSurface,
                      ),
                    ),
                  ),
                  Text(
                    remaining,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.dangerTitle,
                      fontFeatures: [FontFeature.tabularFigures()],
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

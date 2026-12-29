import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/auth_dummy_data.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text_field.dart';

/// A6 · Masuk (akun lama).
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  static const String subtitle = 'Masuk dengan email dan password, atau akun '
      'Google yang Anda pakai saat daftar.';

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      children: [
        const AuthBackButton(fallbackRouteName: RouteNames.welcome),
        const AuthHeading(title: 'Masuk', subtitle: subtitle),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            const AuthTextField(
              label: 'Email',
              initialValue: AuthDummyData.email,
              prefixIcon: Icons.mail_outline_rounded,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
            ),
            AuthTextField(
              label: 'Password',
              labelTrailing: AuthTextLink(
                label: 'Lupa password?',
                onTap: () => context.pushNamed(RouteNames.forgotPassword),
              ),
              initialValue: AuthDummyData.password,
              prefixIcon: Icons.lock_outline_rounded,
              obscurable: true,
              textInputAction: TextInputAction.done,
            ),
          ],
        ),
        AuthPrimaryButton(
          label: 'Masuk',
          onPressed: () => context.goNamed(RouteNames.home),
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
        const AuthNotice(
          icon: Icons.smartphone_rounded,
          text: 'Masuk dari HP baru akan mendaftarkan perangkat ini. '
              'Maksimal 2 perangkat per akun.',
        ),
        const Spacer(),
        AuthDemoLinks(
          links: [
            (
              label: 'password salah 5×',
              onTap: () => context.pushReplacementNamed(RouteNames.loginLocked),
            ),
          ],
        ),
        AuthLinkText.footer(
          prompt: 'Belum punya akun?',
          link: 'Daftar',
          onTap: () => context.pushReplacementNamed(RouteNames.register),
        ),
      ],
    );
  }
}

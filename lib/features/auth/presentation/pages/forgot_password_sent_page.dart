import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/auth_dummy_data.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';

/// R2 · Cek email (tautan reset terkirim). Shown the same way whether or not
/// the email is registered.
class ForgotPasswordSentPage extends StatelessWidget {
  const ForgotPasswordSentPage({super.key});

  static const List<String> _tips = [
    'Periksa folder Spam atau Promosi.',
    'Pastikan email yang Anda ketik benar.',
    'Tunggu beberapa menit, lalu kirim ulang.',
  ];

  void _back(BuildContext context) => context.canPop()
      ? context.pop()
      : context.goNamed(RouteNames.forgotPassword);

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      children: [
        const AuthBackButton(fallbackRouteName: RouteNames.forgotPassword),
        const AuthStatusIcon(
          icon: Icons.mail_outline_rounded,
          color: AppColors.primary,
          background: AppColors.primarySoftAlt,
        ),
        AuthHeading(
          title: 'Cek email Anda',
          subtitleSpan: TextSpan(
            children: [
              const TextSpan(text: 'Jika '),
              authStrong(AuthDummyData.email),
              const TextSpan(
                text: ' terdaftar, kami sudah mengirim tautan untuk mengatur '
                    'ulang password. Buka email itu dari HP ini.',
              ),
            ],
          ),
        ),
        AuthCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              const Text(
                'Belum menerima email?',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
              for (final tip in _tips)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      width: 18,
                      child: Text(
                        '•',
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.45,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        tip,
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.45,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
        const AuthOutlinedButton(
          label: 'Kirim ulang dalam ${AuthDummyData.resetResendIn}',
          onPressed: null,
        ),
        AuthOutlinedButton(
          label: 'Ganti email',
          onPressed: () => _back(context),
        ),
        const Spacer(),
        AuthDemoLinks(
          links: [
            (
              label: 'buka tautan dari email',
              onTap: () => context.pushNamed(RouteNames.resetPassword),
            ),
            (
              label: 'tautan kedaluwarsa',
              onTap: () => context.pushNamed(RouteNames.resetPasswordInvalid),
            ),
          ],
        ),
      ],
    );
  }
}

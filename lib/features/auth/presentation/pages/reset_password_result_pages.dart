import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';

/// R4 · Password berhasil diubah. Other sessions have been revoked.
class ResetPasswordSuccessPage extends StatelessWidget {
  const ResetPasswordSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      children: [
        const SizedBox(height: 44),
        const AuthStatusIcon(
          icon: Icons.check_rounded,
          color: AppColors.success,
          background: AppColors.successSoft,
        ),
        const AuthHeading(
          title: 'Password berhasil diubah',
          subtitle: 'Silakan masuk dengan password baru Anda.',
        ),
        const AuthCard(
          child: AuthNotice(
            icon: Icons.smartphone_rounded,
            iconColor: AppColors.ink,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  'Perangkat lain sudah dikeluarkan',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  'Semua sesi login lain di akun ini telah dicabut. Bukan Anda '
                  'yang mengubah password? Hubungi dealer segera.',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.45,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
        const Spacer(),
        AuthPrimaryButton(
          label: 'Masuk sekarang',
          onPressed: () => context.goNamed(RouteNames.login),
        ),
      ],
    );
  }
}

/// R5 · Tautan reset sudah dipakai / kedaluwarsa.
class ResetPasswordInvalidPage extends StatelessWidget {
  const ResetPasswordInvalidPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      children: [
        const SizedBox(height: 44),
        const AuthStatusIcon(
          icon: Icons.link_off_rounded,
          color: AppColors.danger,
          background: AppColors.dangerSoft,
        ),
        const AuthHeading(
          title: 'Tautan tidak berlaku',
          subtitle: 'Tautan reset ini sudah pernah dipakai atau sudah '
              'kedaluwarsa. Demi keamanan, setiap tautan hanya bisa dipakai '
              'sekali dalam waktu terbatas.',
        ),
        const AuthNotice(
          icon: Icons.mail_outline_rounded,
          text: 'Minta tautan baru, lalu buka email terbaru yang kami kirim.',
        ),
        const Spacer(),
        AuthPrimaryButton(
          label: 'Minta tautan baru',
          onPressed: () => context.goNamed(RouteNames.forgotPassword),
        ),
        AuthOutlinedButton(
          label: 'Kembali ke Masuk',
          onPressed: () => context.goNamed(RouteNames.login),
        ),
      ],
    );
  }
}

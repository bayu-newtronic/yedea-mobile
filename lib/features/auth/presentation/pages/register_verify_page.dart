import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/auth_dummy_data.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/otp_input.dart';

/// A3 · Verifikasi OTP email — step 2 of 3.
class RegisterVerifyPage extends StatelessWidget {
  const RegisterVerifyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
      spacing: 28,
      children: [
        const _BrandRow(),
        const AuthHeading(
          title: 'Verifikasi email Anda',
          subtitle: 'Kode 6 digit sudah kami kirim ke email Anda. '
              'Kode berlaku 5 menit.',
        ),
        AuthTextField(
          label: 'Email',
          initialValue: AuthDummyData.email,
          prefixIcon: Icons.mail_outline_rounded,
          readOnly: true,
          suffix: AuthTextLink(
            label: 'Ubah',
            onTap: () => context.canPop()
                ? context.pop()
                : context.goNamed(RouteNames.register),
          ),
        ),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            Text(
              'Kode OTP',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
            OtpInput(initialDigits: AuthDummyData.otpPrefill),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 12,
              runSpacing: 4,
              children: [
                Text(
                  'Kirim ulang dalam ${AuthDummyData.otpResendIn}',
                  style: TextStyle(fontSize: 13, color: AppColors.textMuted),
                ),
                Text(
                  'Sisa percobaan: ${AuthDummyData.otpAttemptsLeft}',
                  style: TextStyle(fontSize: 13, color: AppColors.textMuted),
                ),
              ],
            ),
          ],
        ),
        const AuthNotice.brand(
          icon: Icons.info_outline_rounded,
          text: 'Saat ini OTP dikirim lewat email. Pengiriman lewat WhatsApp '
              'akan tersedia setelah diaktifkan admin.',
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            AuthPrimaryButton(
              label: 'Verifikasi & lanjut',
              onPressed: () => context.pushNamed(RouteNames.registerMotor),
            ),
            const Text(
              'Langkah 2 dari 3 · kode OTP hanya dipakai saat registrasi.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.5,
                height: 1.5,
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _BrandRow extends StatelessWidget {
  const _BrandRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.bolt_outlined,
            size: 24,
            color: AppColors.accent,
          ),
        ),
        const Text(
          'YADEA Charge',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
      ],
    );
  }
}

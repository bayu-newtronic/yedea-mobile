import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/features/auth/presentation/auth_dummy_data.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text_field.dart';

/// R1 · Lupa password — masukkan email.
class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      children: [
        const AuthBackButton(fallbackRouteName: RouteNames.login),
        const AuthHeading(
          title: 'Lupa password',
          subtitle: 'Masukkan email akun Anda. Kami akan mengirim tautan '
              'untuk membuat password baru.',
        ),
        const AuthTextField(
          label: 'Email',
          initialValue: AuthDummyData.email,
          prefixIcon: Icons.mail_outline_rounded,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.send,
        ),
        AuthPrimaryButton(
          label: 'Kirim tautan reset',
          onPressed: () => context.pushNamed(RouteNames.forgotPasswordSent),
        ),
        const AuthNotice(
          icon: Icons.schedule_rounded,
          text: 'Tautan hanya bisa dipakai sekali dan berlaku dalam waktu '
              'terbatas.',
        ),
        const Spacer(),
        AuthLinkText.footer(
          prompt: 'Ingat password?',
          link: 'Kembali ke Masuk',
          onTap: () => context.goNamed(RouteNames.login),
        ),
      ],
    );
  }
}

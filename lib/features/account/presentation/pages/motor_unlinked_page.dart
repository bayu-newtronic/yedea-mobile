import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/account/presentation/account_dummy_data.dart';
import 'package:yadea_mobile/features/account/presentation/widgets/account_widgets.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';

/// B18 · Motor dilepas (UNLINKED). Terminal screen: no back button.
class MotorUnlinkedPage extends StatelessWidget {
  const MotorUnlinkedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      spacing: 20,
      children: [
        const SizedBox(height: 44),
        const AuthStatusIcon(
          icon: Icons.link_off_rounded,
          color: AppColors.textMuted,
          background: AppColors.prefixFill,
        ),
        const AuthHeading(
          title: 'Motor sudah dilepas',
          subtitle: 'VIN ${AccountDummyData.vinSuffix} sekarang berstatus '
              'UNLINKED dan bisa didaftarkan oleh pemilik baru.',
        ),
        const MotorSummaryCard(unlinked: true),
        const AuthNotice(
          icon: Icons.info_outline_rounded,
          text: 'Akun Anda tetap aktif tanpa motor terhubung. Anda bisa '
              'mendaftarkan motor lain kapan saja.',
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            AuthPrimaryButton(
              label: 'Daftarkan motor lain',
              onPressed: () => context.pushNamed(RouteNames.accountMotorAdd),
            ),
            AuthOutlinedButton(
              label: 'Kembali ke Beranda',
              onPressed: () => context.goNamed(RouteNames.home),
            ),
            AuthDemoLinks(
              links: [
                (
                  label: 'pemilik baru daftarkan VIN bekas',
                  onTap: () => context.pushNamed(RouteNames.accountMotorUsed),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/account/presentation/account_dummy_data.dart';
import 'package:yadea_mobile/features/account/presentation/widgets/account_widgets.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/charging_widgets.dart';

/// B15 · Detail motor (from B5 or the motor card on B1).
class MotorDetailPage extends StatelessWidget {
  const MotorDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      spacing: 20,
      children: [
        const AuthBackButton(fallbackRouteName: RouteNames.account),
        const AuthHeading(
          title: 'Detail motor',
          subtitle: 'Motor yang terhubung ke akun Anda.',
        ),
        const MotorSummaryCard(),
        const SummaryTable(
          rows: [
            ('Dealer asal', AccountDummyData.dealer),
            ('Tanggal beli', AccountDummyData.purchaseDate),
            (
              'Membership motor',
              's.d. ${AccountDummyData.membershipValidUntil}',
            ),
            ('Kuota gratis bulan ini', AccountDummyData.monthlyQuota),
          ],
        ),
        const AuthNotice(
          icon: Icons.info_outline_rounded,
          text: 'Masa membership mengikuti motor. Jika motor dijual, sisa '
              'masanya berpindah ke pemilik baru.',
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.only(top: 18),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.borderSoft)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 10,
            children: [
              const Text(
                'Menjual motor ini?',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
              const Text(
                'Lepas motor dari akun Anda agar pemilik baru bisa '
                'mendaftarkannya.',
                style: TextStyle(
                  fontSize: 13,
                  height: 1.45,
                  color: AppColors.textMuted,
                ),
              ),
              StopButton(
                label: 'Lepas motor dari akun',
                icon: Icons.link_off_rounded,
                height: 52,
                onPressed: () =>
                    context.pushNamed(RouteNames.accountMotorUnlink),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

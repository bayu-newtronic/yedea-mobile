import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/charging/presentation/charging_dummy_data.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/charging_widgets.dart';

/// B3c · Sesi charging selesai (ringkasan).
class SessionFinishedPage extends StatelessWidget {
  const SessionFinishedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      spacing: 20,
      children: [
        const SizedBox(height: 20),
        Column(
          spacing: 12,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: AppColors.successSoft,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_rounded,
                size: 38,
                color: AppColors.success,
              ),
            ),
            const AuthHeading(
              title: 'Charging selesai',
              subtitle: 'Listrik sudah dimatikan. Anda boleh mencabut kabel '
                  'motor.',
              titleSize: 26,
              alignment: CrossAxisAlignment.center,
            ),
          ],
        ),
        const DarkCard(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 12,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Text(
                      'Energi terisi',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: AppColors.onDarkMuted,
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${ChargingDummyData.delivered} ',
                            style: TextStyle(fontSize: 40, height: 1),
                          ),
                          TextSpan(text: 'kWh', style: TextStyle(fontSize: 18)),
                        ],
                      ),
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              ChargingPill(
                label: '${ChargingDummyData.runningCost} · voucher',
                background: AppColors.accent,
                foreground: AppColors.ink,
              ),
            ],
          ),
        ),
        const SummaryTable(
          rows: [
            ('Titik', ChargingDummyData.pointName),
            ('Waktu', ChargingDummyData.sessionTime),
            ('Durasi', ChargingDummyData.duration),
            ('Alasan berhenti', ChargingDummyData.stopReason),
            ('Sisa kuota hari ini', ChargingDummyData.todayQuotaLeft),
            ('Sisa kuota bulan ini', ChargingDummyData.monthQuotaLeft),
          ],
        ),
        const Spacer(),
        Column(
          spacing: 4,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AuthPrimaryButton(
              label: 'Kembali ke Beranda',
              onPressed: () => context.goNamed(RouteNames.home),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: AuthTextLink(
                  label: 'Lihat riwayat sesi',
                  fontSize: 14,
                  onTap: () => context.goNamed(RouteNames.history),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

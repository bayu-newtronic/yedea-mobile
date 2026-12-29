import 'package:flutter/material.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/charging/presentation/charging_dummy_data.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/charging_widgets.dart';

/// B3a · Konfirmasi hentikan charging. Resolves to `true` when the user
/// confirms, `false`/`null` when they keep charging or dismiss the sheet.
Future<bool?> showStopChargingSheet(BuildContext context) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: AppColors.surface,
    barrierColor: const Color(0x8C17181C),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) => const _StopChargingSheet(),
  );
}

class _StopChargingSheet extends StatelessWidget {
  const _StopChargingSheet();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 18,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  color: AppColors.stopSoft,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.stop_rounded,
                  size: 26,
                  color: AppColors.stop,
                ),
              ),
            ),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Text(
                  'Hentikan charging?',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  'Listrik di titik ${ChargingDummyData.pointShortName} akan '
                  'dimatikan. Kuota hanya terpotong sebesar energi yang sudah '
                  'terisi.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
            const SummaryTable(
              background: AppColors.background,
              borderColor: null,
              rows: [
                ('Sudah terisi', '${ChargingDummyData.delivered} kWh'),
                ('Durasi', ChargingDummyData.duration),
                ('Biaya', '${ChargingDummyData.runningCost} · voucher member'),
              ],
            ),
            StopButton(
              label: 'Hentikan charging',
              filled: true,
              showIcon: false,
              onPressed: () => Navigator.of(context).pop(true),
            ),
            AuthOutlinedButton(
              label: 'Lanjutkan charging',
              onPressed: () => Navigator.of(context).pop(false),
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/charging/presentation/charging_dummy_data.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/charging_widgets.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/stop_charging_sheet.dart';

/// B3 · Sesi charging berjalan.
class ActiveSessionPage extends StatelessWidget {
  const ActiveSessionPage({super.key});

  Future<void> _confirmStop(BuildContext context) async {
    final stop = await showStopChargingSheet(context);
    if (stop == true && context.mounted) {
      // TODO: B3b · retry screen when the stop command doesn't reach the MCB.
      context.goNamed(RouteNames.chargingFinished);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      spacing: 20,
      children: [
        const Row(
          children: [
            AuthBackButton(
              fallbackRouteName: RouteNames.home,
              tooltip: 'Kembali ke beranda',
            ),
            Expanded(
              child: Text(
                ChargingDummyData.pointName,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ),
            SizedBox(width: 44),
          ],
        ),
        const Column(
          spacing: 10,
          children: [
            ChargingPill(
              label: 'Sedang mengisi',
              dot: true,
              fontSize: 12.5,
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            ),
            _ProgressRing(
              value: ChargingDummyData.deliveredKwh / ChargingDummyData.capKwh,
            ),
            Text(
              'Sisa ${ChargingDummyData.remainingBeforeCap} sebelum plafon '
              'sesi tercapai',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppColors.textMuted),
            ),
          ],
        ),
        const IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 10,
            children: [
              Expanded(
                child: _StatTile(label: 'Daya', value: ChargingDummyData.power),
              ),
              Expanded(
                child: _StatTile(
                  label: 'Hari ini',
                  value: ChargingDummyData.todayProgress,
                ),
              ),
              Expanded(
                child: _StatTile(
                  label: 'Durasi',
                  value: ChargingDummyData.duration,
                ),
              ),
            ],
          ),
        ),
        const _BillingCard(),
        const Spacer(),
        StopButton(
          label: 'Hentikan charging',
          onPressed: () => _confirmStop(context),
        ),
      ],
    );
  }
}

class _ProgressRing extends StatelessWidget {
  final double value;

  const _ProgressRing({required this.value});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Terisi ${ChargingDummyData.delivered} dari '
          '${ChargingDummyData.sessionCap}',
      child: SizedBox(
        width: 232,
        height: 232,
        child: CustomPaint(
          painter: _RingPainter(value: value.clamp(0, 1)),
          child: const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 2,
              children: [
                Text(
                  ChargingDummyData.delivered,
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w700,
                    height: 1,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  'dari ${ChargingDummyData.sessionCap} plafon',
                  style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double value;

  const _RingPainter({required this.value});

  static const double _stroke = 16;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - _stroke) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.ringTrack
        ..style = PaintingStyle.stroke
        ..strokeWidth = _stroke,
    );
    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * value,
      false,
      Paint()
        ..color = AppColors.charging
        ..style = PaintingStyle.stroke
        ..strokeWidth = _stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_RingPainter oldDelegate) => oldDelegate.value != value;
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;

  const _StatTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.borderSoft),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              color: AppColors.textMuted,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}

class _BillingCard extends StatelessWidget {
  const _BillingCard();

  @override
  Widget build(BuildContext context) {
    Widget row(String label, String value) => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 13.5,
                color: AppColors.textMuted,
              ),
            ),
            Expanded(
              child: Text(
                value,
                textAlign: TextAlign.end,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ),
          ],
        );

    return AuthCard(
      borderColor: AppColors.borderSoft,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          row('Sumber', ChargingDummyData.source),
          row('Biaya berjalan', ChargingDummyData.runningCost),
          const Divider(height: 1, color: AppColors.borderSoft),
          const Text(
            'Listrik otomatis diputus saat plafon tercapai, atau saat daya di '
            'bawah ambang selama 5 menit (baterai penuh).',
            style: TextStyle(
              fontSize: 12.5,
              height: 1.45,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

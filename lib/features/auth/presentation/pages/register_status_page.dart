import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/auth_dummy_data.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';

/// A5 · Status pendaftaran — waiting for the dealer admin's review.
class RegisterStatusPage extends StatelessWidget {
  const RegisterStatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
      spacing: 20,
      children: [
        Column(
          spacing: 12,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: AppColors.warningSoft,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.schedule_rounded,
                size: 34,
                color: AppColors.warning,
              ),
            ),
            const AuthHeading(
              title: 'Pendaftaran sedang direview',
              subtitle: 'Admin Dealer ${AuthDummyData.dealer} akan memeriksa '
                  'dokumen Anda paling lambat ${AuthDummyData.reviewDeadline}.',
              titleSize: 24,
              subtitleSize: 14,
              alignment: CrossAxisAlignment.center,
            ),
          ],
        ),
        const AuthCard(
          borderColor: AppColors.borderSoft,
          child: Column(
            children: [
              _TimelineStep(
                title: 'Akun terverifikasi',
                subtitle: 'Email dikonfirmasi lewat OTP',
                state: _StepState.done,
                lineDone: true,
              ),
              _TimelineStep(
                title: 'Motor didaftarkan',
                subtitle: '${AuthDummyData.registeredAt} · faktur terunggah',
                state: _StepState.done,
              ),
              _TimelineStep(
                title: 'Review admin dealer',
                subtitle: 'Sedang berlangsung · maks. 1×24 jam',
                state: _StepState.active,
              ),
              _TimelineStep(
                title: 'Kuota gratis aktif',
                subtitle: '${AuthDummyData.monthlyQuota} · berlaku 24 bulan '
                    'sejak tanggal beli',
                state: _StepState.pending,
                isLast: true,
              ),
            ],
          ),
        ),
        const AuthCard(
          borderColor: AppColors.borderSoft,
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Column(
            spacing: 8,
            children: [
              _DetailRow(label: 'VIN', value: AuthDummyData.vin),
              _DetailRow(label: 'Dealer', value: AuthDummyData.dealer),
              _DetailRow(
                label: 'Tanggal beli',
                value: AuthDummyData.purchaseDateLabel,
              ),
            ],
          ),
        ),
        const AuthNotice.brand(
          icon: Icons.notifications_none_rounded,
          text: 'Kami kirim notifikasi email begitu disetujui atau jika '
              'dokumen perlu diperbaiki.',
        ),
        const Spacer(),
        AuthPrimaryButton(
          label: 'Ke beranda',
          onPressed: () => context.goNamed(RouteNames.home),
        ),
      ],
    );
  }
}

enum _StepState { done, active, pending }

class _TimelineStep extends StatelessWidget {
  final String title;
  final String subtitle;
  final _StepState state;
  final bool lineDone;
  final bool isLast;

  const _TimelineStep({
    required this.title,
    required this.subtitle,
    required this.state,
    this.lineDone = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Column(
            children: [
              _marker(),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    constraints: const BoxConstraints(minHeight: 20),
                    color: lineDone ? AppColors.primary : AppColors.border,
                  ),
                ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: state == _StepState.pending
                          ? AppColors.textMuted
                          : AppColors.ink,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight:
                          state == _StepState.active ? FontWeight.w600 : null,
                      color: state == _StepState.active
                          ? AppColors.warning
                          : AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _marker() {
    switch (state) {
      case _StepState.done:
        return Container(
          width: 24,
          height: 24,
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check_rounded, size: 14, color: Colors.white),
        );
      case _StepState.active:
        return Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: AppColors.warningSoft,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.warning, width: 2),
          ),
        );
      case _StepState.pending:
        return Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.stepIdle, width: 2),
          ),
        );
    }
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 13.5, color: AppColors.textMuted),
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
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/account/presentation/account_dummy_data.dart';
import 'package:yadea_mobile/features/auth/presentation/auth_dummy_data.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/motor_form_widgets.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/charging_widgets.dart';

/// A10 · Pemilik baru daftarkan VIN bekas (a VIN that a previous owner
/// unlinked). Always reviewed by the dealer; the new owner gets the rest of
/// the motor's membership, not a new one.
class RegisterUsedMotorPage extends StatefulWidget {
  const RegisterUsedMotorPage({super.key});

  @override
  State<RegisterUsedMotorPage> createState() => _RegisterUsedMotorPageState();
}

class _RegisterUsedMotorPageState extends State<RegisterUsedMotorPage> {
  String _motorType = AuthDummyData.motorTypes.first;

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      spacing: 18,
      children: [
        const Row(
          spacing: 8,
          children: [
            AuthBackButton(fallbackRouteName: RouteNames.account),
            Expanded(
              child: Text(
                'Akun: ${AccountDummyData.newOwnerName}',
                style: TextStyle(fontSize: 13, color: AppColors.textMuted),
              ),
            ),
          ],
        ),
        const AuthHeading(
          title: 'Daftarkan motor YADEA',
          subtitle: 'Membeli motor YADEA bekas? Daftarkan VIN-nya untuk '
              'melanjutkan sisa kuota charging gratis.',
          titleSize: 26,
          subtitleSize: 14,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            AuthTextField(
              label: 'Nomor rangka (VIN)',
              initialValue: AccountDummyData.usedVin,
              height: 48,
              radius: 12,
              letterSpacing: 0.5,
              suffix: ScanVinButton(
                onTap: () => showComingSoon(context, 'Pindai stiker VIN'),
              ),
            ),
            const _PreviouslyRegisteredNotice(),
            AuthValueBox(
              label: 'Tipe motor',
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _motorType,
                  isExpanded: true,
                  borderRadius: BorderRadius.circular(12),
                  dropdownColor: AppColors.surface,
                  icon: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColors.textMuted,
                  ),
                  style: const TextStyle(fontSize: 15, color: AppColors.ink),
                  items: [
                    for (final type in AuthDummyData.motorTypes)
                      DropdownMenuItem(value: type, child: Text(type)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _motorType = v);
                  },
                ),
              ),
            ),
            UploadedDocumentField(
              label: 'Foto STNK atas nama Anda',
              fileName: AccountDummyData.usedDocumentName,
              fileSize: AccountDummyData.usedDocumentSize,
              onReplace: () => showComingSoon(context, 'Ganti foto'),
            ),
          ],
        ),
        const AuthNotice.warning(
          icon: Icons.schedule_rounded,
          text: 'Pendaftaran motor bekas selalu diperiksa admin dealer, '
              'maksimal 1×24 jam. Kuota gratis aktif setelah disetujui.',
        ),
        const Spacer(),
        AuthPrimaryButton(
          label: 'Kirim pendaftaran',
          onPressed: () => context.goNamed(RouteNames.registerStatus),
        ),
      ],
    );
  }
}

/// Blue "Motor ini pernah terdaftar" box under the VIN field.
class _PreviouslyRegisteredNotice extends StatelessWidget {
  const _PreviouslyRegisteredNotice();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.infoSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.infoBorder),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 1),
            child: Icon(
              Icons.info_outline_rounded,
              size: 18,
              color: AppColors.info,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  'Motor ini pernah terdaftar',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.infoTitle,
                  ),
                ),
                Text(
                  'Pemilik sebelumnya sudah melepasnya. Jika disetujui, Anda '
                  'mendapat sisa masa membership motor ini s.d. '
                  '${AccountDummyData.usedMembershipUntil} (24 bulan dari '
                  'tanggal beli pertama ${AccountDummyData.usedFirstPurchase}'
                  '), bukan masa baru.',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.45,
                    color: AppColors.onInfoSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

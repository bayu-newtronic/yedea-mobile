import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/auth_dummy_data.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/motor_form_widgets.dart';

/// A4 · Daftar motor (VIN). Step 3 of 3 of the sign-up, and also the
/// "+ Tambah" motor screen from Akun (B5) and B18 when [fromAccount] is set:
/// then there is no step label and no "skip" link.
class RegisterMotorPage extends StatefulWidget {
  final bool fromAccount;

  const RegisterMotorPage({super.key, this.fromAccount = false});

  @override
  State<RegisterMotorPage> createState() => _RegisterMotorPageState();
}

class _RegisterMotorPageState extends State<RegisterMotorPage> {
  static final DateFormat _dateFormat = DateFormat('dd/MM/yyyy');

  String _motorType = AuthDummyData.motorTypes.first;
  DateTime _purchaseDate = AuthDummyData.purchaseDate;

  void _comingSoon(String what) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$what belum tersedia')));
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _purchaseDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _purchaseDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      spacing: 18,
      children: [
        if (widget.fromAccount)
          const AuthBackButton(fallbackRouteName: RouteNames.account)
        else
          Row(
            spacing: 8,
            children: [
              const AuthBackButton(fallbackRouteName: RouteNames.register),
              const Expanded(
                child: Text(
                  'Langkah 3 dari 3',
                  style: TextStyle(fontSize: 13, color: AppColors.textMuted),
                ),
              ),
              Flexible(
                child: AuthTextLink(
                  label: 'Lewati, jadi non-member',
                  onTap: () => context.goNamed(RouteNames.home),
                ),
              ),
            ],
          ),
        const AuthHeading(
          title: 'Daftarkan motor YADEA',
          subtitle: 'Motor yang dibeli di dealer kami mendapat kuota charging '
              'gratis setelah disetujui admin.',
          titleSize: 26,
          subtitleSize: 14,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            AuthTextField(
              label: 'Nomor rangka (VIN)',
              initialValue: AuthDummyData.vin,
              height: 48,
              radius: 12,
              letterSpacing: 0.5,
              suffix: ScanVinButton(
                onTap: () => _comingSoon('Pindai stiker VIN'),
              ),
            ),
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
            Row(
              spacing: 12,
              children: [
                Expanded(
                  child: AuthValueBox(
                    label: 'Tanggal beli',
                    onTap: _pickDate,
                    child: Text(_dateFormat.format(_purchaseDate)),
                  ),
                ),
                const Expanded(
                  child: AuthValueBox(
                    label: 'Dealer',
                    child: Text(AuthDummyData.dealer),
                  ),
                ),
              ],
            ),
            UploadedDocumentField(
              label: 'Foto STNK atau faktur pembelian',
              fileName: AuthDummyData.uploadedFileName,
              fileSize: AuthDummyData.uploadedFileSize,
              onReplace: () => _comingSoon('Ganti foto'),
            ),
          ],
        ),
        const AuthNotice.warning(
          icon: Icons.schedule_rounded,
          text: 'Admin dealer memeriksa pendaftaran maksimal 1×24 jam. '
              'Kuota gratis aktif setelah disetujui.',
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

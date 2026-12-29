import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/account/presentation/account_dummy_data.dart';
import 'package:yadea_mobile/features/account/presentation/widgets/account_widgets.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text_field.dart';

/// B6 · Ubah profil. Only the name and phone number are editable; the
/// verified email is changed through the dealer.
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  String _name = AccountDummyData.fullName;
  String _phone = AccountDummyData.phone;

  bool get _nameValid => _name.trim().isNotEmpty;

  /// Indonesian mobile numbers after +62: 9–12 digits.
  bool get _phoneValid {
    final digits = _phone.replaceAll(' ', '').length;
    return digits >= 9 && digits <= 12;
  }

  void _close() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.goNamed(RouteNames.account);
    }
  }

  void _save() {
    // TODO: send the changes to the API.
    showAccountMessage(context, 'Profil diperbarui');
    _close();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      children: [
        const AuthBackButton(fallbackRouteName: RouteNames.account),
        const AuthHeading(
          title: 'Ubah profil',
          subtitle: 'Perbarui nama dan nomor HP agar dealer bisa menghubungi '
              'Anda.',
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            AuthTextField(
              label: 'Nama lengkap',
              initialValue: AccountDummyData.fullName,
              prefixIcon: Icons.person_outline_rounded,
              textInputAction: TextInputAction.next,
              helperText: _nameValid ? null : 'Nama wajib diisi',
              helperColor: AppColors.danger,
              onChanged: (v) => setState(() => _name = v),
            ),
            AuthTextField(
              label: 'Nomor HP (WhatsApp)',
              initialValue: AccountDummyData.phone,
              prefixText: '+62',
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp('[0-9 ]')),
              ],
              helperText: _phoneValid ? null : 'Nomor HP 9–12 digit',
              helperColor: AppColors.danger,
              onChanged: (v) => setState(() => _phone = v),
            ),
            const AuthTextField(
              label: 'Email',
              initialValue: AccountDummyData.email,
              prefixIcon: Icons.lock_outline_rounded,
              enabled: false,
              helperText: 'Email terverifikasi tidak bisa diubah sendiri. '
                  'Hubungi dealer jika perlu mengganti email.',
            ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            AuthPrimaryButton(
              label: 'Simpan perubahan',
              onPressed: _nameValid && _phoneValid ? _save : null,
            ),
            SizedBox(
              height: 48,
              child: TextButton(
                onPressed: _close,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  textStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text('Batal'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

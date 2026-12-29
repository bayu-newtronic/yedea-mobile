import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/account/presentation/account_dummy_data.dart';
import 'package:yadea_mobile/features/account/presentation/widgets/account_widgets.dart';
import 'package:yadea_mobile/features/account/presentation/widgets/unlink_blocked_sheet.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/charging_widgets.dart';

/// B16 · Konfirmasi lepas motor (unlink), confirmed with the password or
/// Google.
class UnlinkMotorPage extends StatefulWidget {
  const UnlinkMotorPage({super.key});

  @override
  State<UnlinkMotorPage> createState() => _UnlinkMotorPageState();
}

class _UnlinkMotorPageState extends State<UnlinkMotorPage> {
  String _password = AccountDummyData.currentPassword;

  void _unlink() {
    // TODO: unlink through the API; a running session answers with B17.
    context.goNamed(RouteNames.accountMotorUnlinked);
  }

  void _cancel() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.goNamed(RouteNames.accountMotor);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      spacing: 20,
      children: [
        const AuthBackButton(fallbackRouteName: RouteNames.accountMotor),
        const AuthHeading(
          title: 'Lepas motor dari akun?',
          subtitle:
              'Pastikan motor ini memang sudah dijual atau dipindahtangankan.',
        ),
        const MotorSummaryCard(),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            _Consequence(
              icon: Icons.remove_circle_outline_rounded,
              text: 'Kuota gratis motor ini tidak bisa lagi dipakai dari akun '
                  'Anda.',
            ),
            _Consequence(
              icon: Icons.calendar_today_outlined,
              text: 'Sisa masa membership (s.d. '
                  '${AccountDummyData.membershipValidUntil}) ikut motor, '
                  'bukan akun Anda.',
            ),
            _Consequence(
              icon: Icons.person_outline_rounded,
              text: 'Pemilik baru perlu mendaftarkan VIN ini dan menunggu '
                  'persetujuan dealer.',
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 6,
          children: [
            AuthTextField(
              label: 'Konfirmasi dengan password',
              initialValue: AccountDummyData.currentPassword,
              prefixIcon: Icons.lock_outline_rounded,
              obscurable: true,
              onChanged: (v) => setState(() => _password = v),
            ),
            AuthLinkText(
              fontSize: 12.5,
              parts: [
                (text: 'Masuk dengan Google? ', onTap: null),
                // TODO: re-authenticate with Google before unlinking.
                (text: 'Konfirmasi dengan Google', onTap: _unlink),
              ],
            ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            StopButton(
              label: 'Lepas motor',
              filled: true,
              showIcon: false,
              onPressed: _password.isEmpty ? null : _unlink,
            ),
            SizedBox(
              height: 44,
              child: TextButton(
                onPressed: _cancel,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  textStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                child: const Text('Batal'),
              ),
            ),
            AuthDemoLinks(
              links: [
                (
                  label: 'masih ada sesi aktif',
                  onTap: () => showUnlinkBlockedSheet(context),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _Consequence extends StatelessWidget {
  final IconData icon;
  final String text;

  const _Consequence({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(icon, size: 17, color: AppColors.textMuted),
        ),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              height: 1.45,
              color: AppColors.textBody,
            ),
          ),
        ),
      ],
    );
  }
}

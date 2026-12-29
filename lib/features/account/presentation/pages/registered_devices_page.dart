import 'package:flutter/material.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/account/presentation/account_dummy_data.dart';
import 'package:yadea_mobile/features/account/presentation/widgets/account_widgets.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/charging_widgets.dart';

/// B20 · Perangkat terdaftar. Other devices can be signed out; the current
/// one can't.
class RegisteredDevicesPage extends StatefulWidget {
  const RegisteredDevicesPage({super.key});

  @override
  State<RegisteredDevicesPage> createState() => _RegisteredDevicesPageState();
}

class _RegisteredDevicesPageState extends State<RegisteredDevicesPage> {
  final List<RegisteredDevice> _devices = [...AccountDummyData.devices];

  Future<void> _remove(RegisteredDevice device) async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierColor: const Color(0x7317181C),
      builder: (context) => const _RemoveDeviceDialog(),
    );
    if (confirmed != true || !mounted) return;
    // TODO: revoke the device's session through the API.
    setState(() => _devices.remove(device));
    showAccountMessage(context, 'Perangkat dikeluarkan dari akun');
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      spacing: 16,
      children: [
        const AuthBackButton(fallbackRouteName: RouteNames.account),
        AuthHeading(
          title: 'Perangkat',
          titleSize: 26,
          subtitleSize: 14,
          subtitle: '${_devices.length} dari maksimal '
              '${AccountDummyData.maxDevices} perangkat terdaftar. Aplikasi '
              'mobile dan browser dihitung bersama.',
        ),
        AccountGroup(
          children: [
            for (final device in _devices)
              _DeviceRow(
                device: device,
                onRemove: device.isCurrent ? null : () => _remove(device),
              ),
          ],
        ),
        const AuthNotice.brand(
          icon: Icons.info_outline_rounded,
          text: 'Melepas perangkat membuatnya keluar dari akun. Setiap login '
              'dari perangkat baru tetap butuh password atau akun Google, dan '
              'kami kirim email pemberitahuan.',
        ),
      ],
    );
  }
}

class _DeviceRow extends StatelessWidget {
  final RegisteredDevice device;
  final VoidCallback? onRemove;

  const _DeviceRow({required this.device, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        spacing: 12,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              device.isBrowser
                  ? Icons.desktop_windows_outlined
                  : Icons.smartphone_outlined,
              size: 20,
              color: AppColors.textMuted,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  device.name,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  device.detail,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          if (device.isCurrent)
            const ChargingPill(
              label: 'Perangkat ini',
              foreground: AppColors.voucherText,
              fontSize: 11,
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            )
          else
            SizedBox(
              height: 36,
              child: OutlinedButton(
                onPressed: onRemove,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.stop,
                  side: const BorderSide(color: AppColors.border),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                child: const Text('Lepas'),
              ),
            ),
        ],
      ),
    );
  }
}

class _RemoveDeviceDialog extends StatelessWidget {
  const _RemoveDeviceDialog();

  @override
  Widget build(BuildContext context) {
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );
    const buttonText = TextStyle(fontSize: 14, fontWeight: FontWeight.w600);
    return AlertDialog(
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text(
        'Keluarkan perangkat ini?',
        style: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
        ),
      ),
      content: const Text(
        'Perangkat akan keluar dari akun dan slot perangkat jadi tersedia.',
        style: TextStyle(
          fontSize: 14,
          height: 1.5,
          color: AppColors.textMuted,
        ),
      ),
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(false),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.ink,
            side: const BorderSide(color: AppColors.border),
            minimumSize: const Size(0, 44),
            shape: buttonShape,
            textStyle: buttonText,
          ),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.stop,
            foregroundColor: Colors.white,
            elevation: 0,
            minimumSize: const Size(0, 44),
            shape: buttonShape,
            textStyle: buttonText,
          ),
          child: const Text('Keluarkan'),
        ),
      ],
    );
  }
}

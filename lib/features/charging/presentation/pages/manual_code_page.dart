import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:yadea_mobile/features/charging/presentation/charging_dummy_data.dart';

/// B2-1 · Ketik kode titik manual (fallback when the QR can't be scanned).
class ManualCodePage extends StatefulWidget {
  const ManualCodePage({super.key});

  /// Shape of a charging point code, e.g. `BKS-B02-7`.
  // TODO: also verify the check digit once its algorithm is specified.
  static final RegExp codePattern = RegExp(r'^[A-Z]{3}-[A-Z]\d{2}-\d$');

  @override
  State<ManualCodePage> createState() => _ManualCodePageState();
}

class _ManualCodePageState extends State<ManualCodePage> {
  late final TextEditingController _controller =
      TextEditingController(text: ChargingDummyData.pointCode);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _isValid =>
      ManualCodePage.codePattern.hasMatch(_controller.text.trim());

  void _backToScanner() => context.canPop()
      ? context.pop()
      : context.goNamed(RouteNames.chargingScan);

  @override
  Widget build(BuildContext context) {
    final valid = _isValid;
    final empty = _controller.text.isEmpty;

    return AuthScaffold(
      spacing: 20,
      children: [
        const AuthBackButton(
          fallbackRouteName: RouteNames.chargingScan,
          tooltip: 'Kembali ke scan QR',
        ),
        const AuthHeading(
          title: 'Ketik kode titik',
          subtitle: 'Kode tercetak di bawah QR pada stiker titik charging.',
        ),
        const Center(child: _StickerIllustration()),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 6,
          children: [
            const Text(
              'Kode titik charging',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
            // Fixed height: the outlined decorator under-reports its intrinsic
            // height, which overflows the page's fill-remaining layout.
            SizedBox(
              height: 56,
              child: TextField(
                controller: _controller,
                expands: true,
                maxLines: null,
                textAlignVertical: TextAlignVertical.center,
                onChanged: (_) => setState(() {}),
                textCapitalization: TextCapitalization.characters,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp('[A-Za-z0-9-]')),
                  LengthLimitingTextInputFormatter(9),
                  _UpperCaseFormatter(),
                ],
                cursorColor: AppColors.primary,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.8,
                  color: AppColors.ink,
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.surface,
                  hintText: 'XXX-X00-0',
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  enabledBorder: _border(
                    valid ? AppColors.success : AppColors.border,
                    valid ? 1.5 : 1,
                  ),
                  focusedBorder: _border(
                    valid ? AppColors.success : AppColors.primary,
                    1.5,
                  ),
                ),
              ),
            ),
            if (!empty)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  Icon(
                    valid ? Icons.check_rounded : Icons.info_outline_rounded,
                    size: 15,
                    color: valid ? AppColors.success : AppColors.textMuted,
                  ),
                  Expanded(
                    child: Text(
                      valid
                          ? 'Format dan angka cek benar'
                          : 'Format kode: 3 huruf, titik, angka cek '
                              '(mis. BKS-B02-7)',
                      style: TextStyle(
                        fontSize: 12.5,
                        height: 1.45,
                        fontWeight: valid ? FontWeight.w600 : null,
                        color: valid ? AppColors.success : AppColors.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.successSurface,
            border: Border.all(color: AppColors.successBorder),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Row(
            spacing: 10,
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 18,
                color: AppColors.success,
              ),
              Expanded(
                child: Text(
                  'Lokasi Anda terdeteksi · '
                  '${ChargingDummyData.distanceToPoint} dari '
                  '${ChargingDummyData.dealer}',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.onSuccessSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 4,
          children: [
            AuthPrimaryButton(
              label: 'Lanjut',
              onPressed: valid
                  ? () => context.pushReplacementNamed(RouteNames.chargingStart)
                  : null,
            ),
            SizedBox(
              height: 48,
              child: TextButton.icon(
                onPressed: _backToScanner,
                icon: const Icon(Icons.qr_code_scanner_rounded, size: 18),
                label: const Text('Kembali ke scan QR'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  textStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  static OutlineInputBorder _border(Color color, double width) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: color, width: width),
      );
}

class _UpperCaseFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) =>
      newValue.copyWith(text: newValue.text.toUpperCase());
}

/// Mini sticker showing where the code is printed.
class _StickerIllustration extends StatelessWidget {
  const _StickerIllustration();

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: 180,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.borderSoft),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: const Text(
                'YADEA Charge',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                spacing: 6,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.prefixFill,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.qr_code_2_rounded,
                      size: 48,
                      color: AppColors.stepIdle,
                    ),
                  ),
                  Text(
                    '${ChargingDummyData.dealer} · kode manual',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textMuted,
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.primary, width: 2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      ChargingDummyData.pointCode,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

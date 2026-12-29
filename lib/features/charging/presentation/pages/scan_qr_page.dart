import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';

/// B2-0 · Scan QR (kamera). The camera preview is a placeholder frame until a
/// scanner package is added.
class ScanQrPage extends StatefulWidget {
  const ScanQrPage({super.key});

  @override
  State<ScanQrPage> createState() => _ScanQrPageState();
}

class _ScanQrPageState extends State<ScanQrPage> {
  bool _torchOn = false;

  void _close() =>
      context.canPop() ? context.pop() : context.goNamed(RouteNames.home);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scannerBackground,
      body: Column(
        children: [
          Expanded(
            child: SafeArea(
              bottom: false,
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints:
                        BoxConstraints(minHeight: constraints.maxHeight),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              _DarkRoundButton(
                                icon: Icons.close_rounded,
                                tooltip: 'Tutup',
                                onTap: _close,
                              ),
                              const Expanded(
                                child: Text(
                                  'Scan QR titik charging',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              _DarkRoundButton(
                                icon: _torchOn
                                    ? Icons.flashlight_on_rounded
                                    : Icons.flashlight_off_rounded,
                                tooltip: _torchOn
                                    ? 'Matikan senter'
                                    : 'Nyalakan senter',
                                // TODO: toggle the camera torch.
                                onTap: () =>
                                    setState(() => _torchOn = !_torchOn),
                              ),
                            ],
                          ),
                          const SizedBox(height: 32),
                          const _ScannerFrame(),
                          const SizedBox(height: 20),
                          const SizedBox(
                            width: 280,
                            child: Text(
                              'Arahkan kamera ke stiker QR di titik charging. '
                              'QR akan terbaca otomatis.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14.5,
                                height: 1.5,
                                color: AppColors.onDarkText,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          AuthDemoLinks(
                            labelColor: AppColors.scannerHint,
                            linkColor: AppColors.scannerLink,
                            links: [
                              (
                                label: 'QR terbaca',
                                onTap: () => context.pushReplacementNamed(
                                      RouteNames.chargingStart,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          _ManualCodeSheet(
            onTap: () => context.pushNamed(RouteNames.chargingCode),
          ),
        ],
      ),
    );
  }
}

class _DarkRoundButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _DarkRoundButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: AppColors.darkSurface,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Icon(icon, size: 20, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

/// 248×248 viewfinder with orange corner brackets and a scan line.
class _ScannerFrame extends StatelessWidget {
  const _ScannerFrame();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Bingkai pemindai QR',
      image: true,
      child: SizedBox(
        width: 248,
        height: 248,
        child: CustomPaint(
          painter: const _CornerBracketsPainter(),
          child: Center(
            child: Container(
              height: 2,
              margin: const EdgeInsets.symmetric(horizontal: 24),
              color: AppColors.accent.withValues(alpha: 0.8),
            ),
          ),
        ),
      ),
    );
  }
}

class _CornerBracketsPainter extends CustomPainter {
  const _CornerBracketsPainter();

  static const double _radius = 24;
  static const double _arm = 44;
  static const double _stroke = 4;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(_radius)),
      Paint()..color = Colors.white.withValues(alpha: 0.04),
    );

    final paint = Paint()
      ..color = AppColors.accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..strokeCap = StrokeCap.round;
    const i = _stroke / 2;
    const r = _radius - i;
    final w = size.width - i;
    final h = size.height - i;

    final path = Path()
      // top-left
      ..moveTo(i, _arm)
      ..lineTo(i, i + r)
      ..arcToPoint(const Offset(i + r, i), radius: const Radius.circular(r))
      ..lineTo(_arm, i)
      // top-right
      ..moveTo(w - _arm + i, i)
      ..lineTo(w - r, i)
      ..arcToPoint(Offset(w, i + r), radius: const Radius.circular(r))
      ..lineTo(w, _arm)
      // bottom-right
      ..moveTo(w, h - _arm + i)
      ..lineTo(w, h - r)
      ..arcToPoint(Offset(w - r, h), radius: const Radius.circular(r))
      ..lineTo(w - _arm + i, h)
      // bottom-left
      ..moveTo(_arm, h)
      ..lineTo(i + r, h)
      ..arcToPoint(Offset(i, h - r), radius: const Radius.circular(r))
      ..lineTo(i, h - _arm + i);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CornerBracketsPainter oldDelegate) => false;
}

class _ManualCodeSheet extends StatelessWidget {
  final VoidCallback onTap;

  const _ManualCodeSheet({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              const AuthNotice(
                icon: Icons.info_outline_rounded,
                text: 'QR rusak atau kamera tidak bisa dibuka? Ketik kode '
                    'yang tercetak di bawah QR.',
              ),
              SizedBox(
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: onTap,
                  icon: const Icon(Icons.keyboard_outlined, size: 20),
                  label: const Text('Ketik kode manual'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(
                      color: AppColors.primary,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

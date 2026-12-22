import 'package:flutter/material.dart';

/// Top illustration of the welcome screen: the bolt tile inside two rings,
/// with two floating info chips.
class WelcomeHero extends StatelessWidget {
  const WelcomeHero({super.key});

  static const Color _accent = Color(0xFFFF7A1A);
  static const Color _background = Color(0xFF17181C);
  static const Color _ring = Color(0xFF3A3B42);
  static const Color _chip = Color(0xFF26272D);
  static const Color _chipLabel = Color(0xFFC2BEB8);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 380,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _ringOf(300),
          _ringOf(220),
          Container(
            width: 136,
            height: 136,
            decoration: BoxDecoration(
              color: _accent,
              borderRadius: BorderRadius.circular(40),
            ),
            alignment: Alignment.center,
            child: const CustomPaint(
              size: Size(72, 72),
              painter: _BoltPainter(color: _background),
            ),
          ),
          Positioned(
            top: 96,
            right: 52,
            child: _chipBox(
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Kuota bulan ini',
                    style: TextStyle(fontSize: 11.5, color: _chipLabel),
                  ),
                  SizedBox(height: 2),
                  Text(
                    '60 kWh',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 72,
            left: 44,
            child: _chipBox(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: _accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'B-02 tersedia',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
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

  Widget _ringOf(double size) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: _ring),
        ),
      );

  Widget _chipBox({required Widget child}) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: _chip,
          border: Border.all(color: _ring),
          borderRadius: BorderRadius.circular(12),
        ),
        child: child,
      );
}

/// Outline lightning bolt, drawn from the design's 24×24 path
/// `M13 2 4 14h7l-1 8 9-12h-7z`.
class _BoltPainter extends CustomPainter {
  final Color color;

  const _BoltPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24;
    final path = Path()
      ..moveTo(13, 2)
      ..lineTo(4, 14)
      ..lineTo(11, 14)
      ..lineTo(10, 22)
      ..lineTo(19, 10)
      ..lineTo(12, 10)
      ..close();
    canvas.scale(scale);
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_BoltPainter oldDelegate) => oldDelegate.color != color;
}

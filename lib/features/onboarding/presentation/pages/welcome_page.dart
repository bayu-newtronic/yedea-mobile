import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/features/onboarding/presentation/widgets/welcome_hero.dart';

/// A1 · Selamat datang — first screen for users who are not signed in.
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  static const Color background = Color(0xFF17181C);
  static const Color accent = Color(0xFFFF7A1A);
  static const Color _featureText = Color(0xFFE3E0DB);
  static const Color _outlineBorder = Color(0xFF57534E);

  static const List<String> _features = [
    'Kuota kWh bulanan untuk member dealer',
    'Bayar per kWh untuk pengguna umum',
    'Pantau pengisian secara real-time',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const WelcomeHero(),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'YADEA Charge',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: accent,
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'Charging gratis untuk motor YADEA Anda',
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w700,
                                height: 1.15,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 20),
                            for (final (i, feature) in _features.indexed) ...[
                              if (i > 0) const SizedBox(height: 12),
                              _FeatureRow(text: feature),
                            ],
                            const Spacer(),
                            const SizedBox(height: 20),
                            _PrimaryButton(
                              label: 'Buat akun',
                              onPressed: () =>
                                  context.pushNamed(RouteNames.register),
                            ),
                            const SizedBox(height: 12),
                            _SecondaryButton(
                              label: 'Sudah punya akun? Masuk',
                              onPressed: () =>
                                  context.pushNamed(RouteNames.login),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final String text;

  const _FeatureRow({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.check_rounded, size: 18, color: WelcomePage.accent),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14.5,
              color: WelcomePage._featureText,
            ),
          ),
        ),
      ],
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _PrimaryButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: WelcomePage.accent,
          foregroundColor: WelcomePage.background,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        child: Text(label),
      ),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _SecondaryButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: const BorderSide(color: WelcomePage._outlineBorder),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        child: Text(label),
      ),
    );
  }
}

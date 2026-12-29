import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_buttons.dart';
import 'package:yadea_mobile/features/auth/presentation/widgets/auth_text.dart';
import 'package:yadea_mobile/features/charging/presentation/charging_dummy_data.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/charging_widgets.dart';

/// B2 · QR terbaca — konfirmasi titik & mulai sesi.
class StartSessionPage extends StatelessWidget {
  const StartSessionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ink,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _QrHeader(
              onClose: () => context.canPop()
                  ? context.pop()
                  : context.goNamed(RouteNames.home),
            ),
            const Expanded(child: _DetailsSheet()),
          ],
        ),
      ),
    );
  }
}

class _QrHeader extends StatelessWidget {
  final VoidCallback onClose;

  const _QrHeader({required this.onClose});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      child: Stack(
        children: [
          Positioned(
            top: 16,
            left: 20,
            child: Tooltip(
              message: 'Tutup',
              child: Material(
                color: AppColors.darkSurface,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onClose,
                  child: const SizedBox(
                    width: 44,
                    height: 44,
                    child: Icon(
                      Icons.close_rounded,
                      size: 20,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 14,
              children: [
                _QrIllustration(),
                ChargingPill(
                  label: 'QR terenkripsi terverifikasi',
                  icon: Icons.lock_outline_rounded,
                  background: AppColors.accent,
                  foreground: AppColors.ink,
                  fontSize: 12.5,
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Stylised 5×5 QR inside an orange frame.
class _QrIllustration extends StatelessWidget {
  const _QrIllustration();

  static const List<int> _modules = [
    1, 1, 0, 1, 1, //
    1, 0, 1, 0, 1, //
    0, 1, 1, 1, 0, //
    1, 0, 1, 0, 1, //
    1, 1, 0, 1, 1, //
  ];

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: 156,
        height: 156,
        padding: const EdgeInsets.all(21),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.accent, width: 3),
          borderRadius: BorderRadius.circular(20),
        ),
        child: GridView.count(
          crossAxisCount: 5,
          mainAxisSpacing: 6,
          crossAxisSpacing: 6,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            for (final on in _modules)
              DecoratedBox(
                decoration: BoxDecoration(
                  color: on == 1 ? AppColors.onDarkText : Colors.transparent,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DetailsSheet extends StatelessWidget {
  const _DetailsSheet();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        top: false,
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 12,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.stepIdle,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const _PointHeader(),
                    const _Checks(),
                    _MotorRow(
                      // TODO: B1b · pilih VIN for accounts with 2 motors.
                      onChange: () => showComingSoon(context, 'Ganti motor'),
                    ),
                    const _SessionCapCard(),
                    const _PaidFallbackSwitch(),
                    const Spacer(),
                    AuthPrimaryButton(
                      label: 'Mulai charging',
                      icon: Icons.bolt_rounded,
                      onPressed: () => context.pushReplacementNamed(
                        RouteNames.chargingSession,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PointHeader extends StatelessWidget {
  const _PointHeader();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(
                ChargingDummyData.pointName,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              Text(
                ChargingDummyData.pointTariff,
                style: TextStyle(fontSize: 13, color: AppColors.textMuted),
              ),
            ],
          ),
        ),
        ChargingPill(label: 'Tersedia'),
      ],
    );
  }
}

class _Checks extends StatelessWidget {
  const _Checks();

  static const List<String> _items = [
    'Lokasi Anda ${ChargingDummyData.distanceToPoint} dari titik charging',
    'Smart MCB online',
    'Tidak ada sesi lain yang berjalan',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        for (final item in _items)
          Row(
            spacing: 8,
            children: [
              const Icon(
                Icons.check_rounded,
                size: 16,
                color: AppColors.primary,
              ),
              Expanded(
                child: Text(
                  item,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _MotorRow extends StatelessWidget {
  final VoidCallback onChange;

  const _MotorRow({required this.onChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.borderSoft),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        spacing: 12,
        children: [
          const Icon(
            Icons.two_wheeler_rounded,
            size: 20,
            color: AppColors.primary,
          ),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 1,
              children: [
                Text(
                  'Motor yang di-charge',
                  style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                ),
                Text(
                  '${ChargingDummyData.motorType} · VIN '
                  '${ChargingDummyData.vinSuffix}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
          ),
          AuthTextLink(label: 'Ganti', onTap: onChange),
        ],
      ),
    );
  }
}

class _SessionCapCard extends StatelessWidget {
  const _SessionCapCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.borderSoft),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 12,
            children: [
              Expanded(
                child: Text(
                  'Plafon sesi gratis',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
              ),
              Text(
                ChargingDummyData.sessionCap,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: _LimitTile(
                  label: 'Sisa bulan',
                  value: ChargingDummyData.monthLeft,
                ),
              ),
              Expanded(
                child: _LimitTile(
                  label: 'Sisa hari ini',
                  value: ChargingDummyData.todayLeft,
                  highlighted: true,
                ),
              ),
              Expanded(
                child: _LimitTile(
                  label: 'Batas sesi',
                  value: ChargingDummyData.perSessionLimit,
                ),
              ),
            ],
          ),
          Text(
            'Plafon = nilai terkecil dari ketiganya.',
            style: TextStyle(fontSize: 12, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _LimitTile extends StatelessWidget {
  final String label;
  final String value;
  final bool highlighted;

  const _LimitTile({
    required this.label,
    required this.value,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: highlighted ? AppColors.primarySoft : AppColors.background,
        border: highlighted ? Border.all(color: AppColors.primary) : null,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 2,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              color:
                  highlighted ? AppColors.onPrimarySoft : AppColors.textMuted,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}

class _PaidFallbackSwitch extends StatelessWidget {
  const _PaidFallbackSwitch();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  'Lanjut berbayar jika plafon habis',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  'Tersedia setelah modul pembayaran aktif',
                  style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          // Disabled until the payment phase.
          Switch(value: false, onChanged: null),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';
import 'package:yadea_mobile/features/charging/presentation/charging_dummy_data.dart';
import 'package:yadea_mobile/features/charging/presentation/widgets/charging_widgets.dart';

/// B19 · Riwayat sesi & pemakaian voucher.
class SessionHistoryPage extends StatefulWidget {
  const SessionHistoryPage({super.key});

  @override
  State<SessionHistoryPage> createState() => _SessionHistoryPageState();
}

class _SessionHistoryPageState extends State<SessionHistoryPage> {
  String _motor = ChargingDummyData.motorFilters.first;
  String _month = ChargingDummyData.monthFilters.first;

  /// The dummy sessions all belong to the E8S Pro in Dec 2026.
  bool get _hasSessions =>
      _month == ChargingDummyData.monthFilters.first &&
      _motor != ChargingDummyData.motorFilters.last;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar:
          const ChargingBottomNav(current: ChargingTab.history),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          children: [
            const Text(
              'Riwayat sesi',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _FilterChip(
                  icon: Icons.two_wheeler_rounded,
                  value: _motor,
                  options: ChargingDummyData.motorFilters,
                  onSelected: (v) => setState(() => _motor = v),
                ),
                _FilterChip(
                  icon: Icons.calendar_today_outlined,
                  value: _month,
                  options: ChargingDummyData.monthFilters,
                  onSelected: (v) => setState(() => _month = v),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _UsageCard(month: _month),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    _monthHeading(_month),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
                const Text(
                  'VIN ${ChargingDummyData.vinSuffix}',
                  style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (_hasSessions)
              const _SessionList(sessions: ChargingDummyData.sessions)
            else
              const _EmptyHistory(),
          ],
        ),
      ),
    );
  }

  /// "Des 2026" → "DESEMBER 2026".
  static String _monthHeading(String month) {
    const names = {
      'Jan': 'Januari',
      'Feb': 'Februari',
      'Mar': 'Maret',
      'Apr': 'April',
      'Mei': 'Mei',
      'Jun': 'Juni',
      'Jul': 'Juli',
      'Agu': 'Agustus',
      'Sep': 'September',
      'Okt': 'Oktober',
      'Nov': 'November',
      'Des': 'Desember',
    };
    final [short, year] = month.split(' ');
    return '${names[short] ?? short} $year'.toUpperCase();
  }
}

class _FilterChip extends StatelessWidget {
  final IconData icon;
  final String value;
  final List<String> options;
  final ValueChanged<String> onSelected;

  const _FilterChip({
    required this.icon,
    required this.value,
    required this.options,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      initialValue: value,
      onSelected: onSelected,
      position: PopupMenuPosition.under,
      color: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      itemBuilder: (context) => [
        for (final option in options)
          PopupMenuItem(
            value: option,
            child: Row(
              spacing: 12,
              children: [
                Expanded(
                  child: Text(
                    option,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: option == value ? FontWeight.w600 : null,
                    ),
                  ),
                ),
                if (option == value)
                  const Icon(
                    Icons.check_rounded,
                    size: 18,
                    color: AppColors.primary,
                  ),
              ],
            ),
          ),
      ],
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            Icon(icon, size: 16, color: AppColors.textMuted),
            Flexible(
              child: Text(
                value,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 16,
              color: AppColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}

class _UsageCard extends StatelessWidget {
  final String month;

  const _UsageCard({required this.month});

  @override
  Widget build(BuildContext context) {
    const muted = TextStyle(fontSize: 12, color: AppColors.onDarkMuted);
    return DarkCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: Text(
                  'Pemakaian voucher $month',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppColors.onDarkMuted,
                  ),
                ),
              ),
              const Text(
                '${ChargingDummyData.usageSessions} sesi',
                style: muted,
              ),
            ],
          ),
          const Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: ChargingDummyData.usageUsed,
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    height: 1,
                  ),
                ),
                TextSpan(
                  text: ' / 60 kWh terpakai',
                  style: TextStyle(fontSize: 14, color: AppColors.onDarkText),
                ),
              ],
            ),
          ),
          const QuotaBar(
            value:
                ChargingDummyData.usageUsedKwh / ChargingDummyData.monthlyQuota,
          ),
          const Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 12,
            children: [
              Text('Sisa ${ChargingDummyData.usageLeft}', style: muted),
              Text('Periode ${ChargingDummyData.usagePeriod}', style: muted),
            ],
          ),
        ],
      ),
    );
  }
}

class _SessionList extends StatelessWidget {
  final List<SessionRecord> sessions;

  const _SessionList({required this.sessions});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderSoft),
      ),
      child: Column(
        children: [
          for (final (i, session) in sessions.indexed)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                border: i == sessions.length - 1
                    ? null
                    : const Border(
                        bottom: BorderSide(color: AppColors.divider),
                      ),
              ),
              child: _SessionRow(session: session),
            ),
        ],
      ),
    );
  }
}

class _SessionRow extends StatelessWidget {
  final SessionRecord session;

  const _SessionRow({required this.session});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.bolt_outlined,
            size: 18,
            color: AppColors.primary,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(
                session.point,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
              Text(
                session.time,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textMuted,
                ),
              ),
              Text(
                session.reason,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          spacing: 3,
          children: [
            Text(
              session.energy,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
            const ChargingPill(
              label: 'Voucher',
              fontSize: 11,
              foreground: AppColors.voucherText,
              padding: EdgeInsets.symmetric(horizontal: 7, vertical: 1),
            ),
          ],
        ),
      ],
    );
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderSoft),
      ),
      child: const Column(
        spacing: 8,
        children: [
          Icon(Icons.history_rounded, size: 32, color: AppColors.textSubtle),
          Text(
            'Belum ada sesi charging',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
          Text(
            'Sesi untuk motor dan bulan ini akan tampil di sini.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

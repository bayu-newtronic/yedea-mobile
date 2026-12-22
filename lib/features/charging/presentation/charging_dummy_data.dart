/// Sample values shown by the static home & charging screens until they are
/// wired to the API. Taken from the mockup so the UI can be compared side by
/// side.
class ChargingDummyData {
  ChargingDummyData._();

  // Member & motor
  static const String memberName = 'Rina Kartika';
  static const String membershipValidUntil = '12 Des 2028';
  static const String motorType = 'YADEA E8S Pro';
  static const String vinSuffix = '••• 4821';
  static const String dealer = 'Dealer Bekasi';
  static const int motorCount = 1;

  // Quota (B1)
  static const double monthlyQuotaLeft = 41.6;
  static const double monthlyQuota = 60;
  static const String todayUsage = '1,2 / 3 kWh';
  static const String todaySessions = '1 / 2 sesi';

  static const List<NearbyStation> nearbyStations = [
    NearbyStation(
      name: 'Dealer Bekasi',
      distance: '0,4 km',
      available: 1,
      total: 3,
      tariff: 'Rp2.500/kWh · normal',
      busy: false,
    ),
    NearbyStation(
      name: 'Dealer Cibubur',
      distance: '6,8 km',
      available: 1,
      total: 2,
      tariff: 'Rp3.000/kWh · peak s.d. 22:00',
      busy: true,
    ),
  ];

  // Charging point (B2-1, B2)
  static const String pointCode = 'BKS-B02-7';
  static const String pointName = 'Dealer Bekasi · B-02';
  static const String pointShortName = 'B-02';
  static const String pointTariff = 'Rp2.500/kWh · tarif normal s.d. 17:00';
  static const String distanceToPoint = '35 m';

  // Session limits (B2)
  static const String sessionCap = '1,8 kWh';
  static const String monthLeft = '41,6 kWh';
  static const String todayLeft = '1,8 kWh';
  static const String perSessionLimit = '3 kWh';

  // Running session (B3, B3a)
  static const double deliveredKwh = 1.12;
  static const double capKwh = 1.8;
  static const String delivered = '1,12';
  static const String remainingBeforeCap = '0,68 kWh';
  static const String power = '820 W';
  static const String todayProgress = '2,3 / 3 kWh';
  static const String duration = '1:22:10';
  static const String source = 'Voucher member (gratis)';
  static const String runningCost = 'Rp0';

  // Finished session (B3c)
  static const String sessionTime = '18 Des, 08:34 – 09:56';
  static const String stopReason = 'Dihentikan oleh Anda';
  static const String todayQuotaLeft = '0,68 kWh';
  static const String monthQuotaLeft = '40,5 / 60 kWh';

  // History (B19)
  static const List<String> motorFilters = [
    'Semua motor',
    'E8S Pro · ••• 4821',
    'G5 · ••• 6390',
  ];
  static const List<String> monthFilters = [
    'Des 2026',
    'Nov 2026',
    'Okt 2026',
    'Sep 2026',
  ];
  static const String usageUsed = '19,5';
  static const double usageUsedKwh = 19.5;
  static const int usageSessions = 12;
  static const String usageLeft = '40,5 kWh';
  static const String usagePeriod = '1–31 Des';

  static const List<SessionRecord> sessions = [
    SessionRecord(
      point: 'Dealer Bekasi · B-02',
      time: '18 Des, 08:34 · 1j 22m',
      reason: 'Dihentikan oleh Anda',
      energy: '1,12 kWh',
    ),
    SessionRecord(
      point: 'Dealer Bekasi · B-02',
      time: '17 Des, 09:12 · 58m',
      reason: 'Baterai penuh',
      energy: '1,20 kWh',
    ),
    SessionRecord(
      point: 'Dealer Cibubur · C-01',
      time: '16 Des, 18:40 · 2j 40m',
      reason: 'Plafon sesi tercapai',
      energy: '3,00 kWh',
    ),
    SessionRecord(
      point: 'Dealer Bekasi · B-01',
      time: '15 Des, 22:15 · 1j 31m',
      reason: 'Baterai penuh',
      energy: '1,60 kWh',
    ),
  ];
}

class NearbyStation {
  final String name;
  final String distance;
  final int available;
  final int total;
  final String tariff;

  /// Peak tariff / few points left: shown with the amber badge.
  final bool busy;

  const NearbyStation({
    required this.name,
    required this.distance,
    required this.available,
    required this.total,
    required this.tariff,
    required this.busy,
  });
}

class SessionRecord {
  final String point;
  final String time;
  final String reason;
  final String energy;

  const SessionRecord({
    required this.point,
    required this.time,
    required this.reason,
    required this.energy,
  });
}

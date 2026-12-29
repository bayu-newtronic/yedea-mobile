import 'package:yadea_mobile/features/auth/presentation/auth_dummy_data.dart';
import 'package:yadea_mobile/features/charging/presentation/charging_dummy_data.dart';

/// Placeholder content for the account screens (B5–B8, B15, B20) until
/// they're backed by the API. Profile fields are shared with the auth and
/// charging dummies so every screen shows the same member.
class AccountDummyData {
  AccountDummyData._();

  // B5 · Akun & profil
  static const String fullName = AuthDummyData.fullName;
  static const String initials = 'RK';
  static const String tier = 'Tier Member';
  static const String membershipValidUntil =
      ChargingDummyData.membershipValidUntil;
  static const String phone = AuthDummyData.phone;
  static const String email = AuthDummyData.email;
  static const String memberId = 'YDM-2026-000482';
  static const String dealer = ChargingDummyData.dealer;

  // B15 · Detail motor
  static const String vinSuffix = ChargingDummyData.vinSuffix;
  static const String motorTitle = 'YADEA · VIN $vinSuffix';
  static const String vin = AuthDummyData.vin;
  static const String purchaseDate = AuthDummyData.purchaseDateLabel;
  static const String monthlyQuota = '41,6 / 60 kWh';

  // B17 · Lepas motor ditolak (sesi aktif)
  static const String activeSessionPoint = ChargingDummyData.pointName;
  static const String activeSessionProgress =
      '${ChargingDummyData.delivered} kWh · berjalan';

  // A10 · Pemilik baru daftarkan VIN bekas
  static const String newOwnerName = 'Bayu Firmansyah';
  static const String usedVin = 'MH1YD2210RK002240';
  static const String usedMembershipUntil = '3 Mar 2028';
  static const String usedFirstPurchase = '3 Mar 2026';
  static const String usedDocumentName = 'stnk_balik_nama.jpg';
  static const String usedDocumentSize = '1,8 MB';

  // B7 · Ganti password
  static const String currentPassword = AuthDummyData.password;
  static const String newPassword = AuthDummyData.newPassword;

  // B20 · Perangkat terdaftar
  static const int maxDevices = 2;
  static const List<RegisteredDevice> devices = [
    RegisteredDevice(
      name: 'Samsung Galaxy A54',
      detail: 'Aplikasi Android · aktif sekarang',
      isBrowser: false,
      isCurrent: true,
    ),
    RegisteredDevice(
      name: 'Chrome · Windows',
      detail: 'Browser (PWA) · terakhir aktif 12 Des 2026',
      isBrowser: true,
    ),
  ];
}

class RegisteredDevice {
  final String name;
  final String detail;
  final bool isBrowser;

  /// The device this app is running on; it can't be removed from here.
  final bool isCurrent;

  const RegisteredDevice({
    required this.name,
    required this.detail,
    required this.isBrowser,
    this.isCurrent = false,
  });
}

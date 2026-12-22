/// Sample values shown by the static auth screens until they are wired to the
/// API. Taken from the mockup so the UI can be compared side by side.
class AuthDummyData {
  AuthDummyData._();

  static const String fullName = 'Rina Kartika';
  static const String email = 'rina.kartika@email.com';
  static const String phone = '812 3456 7890';
  static const String password = 'rahasia123';
  static const String newPassword = 'yadea2026';

  static const List<String> otpPrefill = ['4', '8', '1'];
  static const String otpResendIn = '0:42';
  static const int otpAttemptsLeft = 5;

  static const String vin = 'MH1YD2210RK004821';
  static const List<String> motorTypes = [
    'YADEA E8S Pro',
    'YADEA G5',
    'YADEA T5',
    'YADEA C-Line',
  ];
  static final DateTime purchaseDate = DateTime(2026, 12, 12);
  static const String purchaseDateLabel = '12 Des 2026';
  static const String dealer = 'Bekasi';
  static const String uploadedFileName = 'faktur_yadea.jpg';
  static const String uploadedFileSize = '1,8 MB';

  static const String registeredAt = '17 Des 2026, 10:12';
  static const String reviewDeadline = '18 Des 2026, 10:12';
  static const String monthlyQuota = '60 kWh/bulan';

  static const String lockRemaining = '14:32';
  static const String resetResendIn = '0:45';
}

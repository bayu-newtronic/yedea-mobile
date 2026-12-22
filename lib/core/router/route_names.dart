/// Names of the [GoRoute]s in `app_router.dart`, for `context.goNamed(...)`.
class RouteNames {
  RouteNames._();

  static const String welcome = 'welcome';

  // B1 · Beranda member & B19 · Riwayat sesi (bottom-nav tabs)
  static const String home = 'home';
  static const String history = 'history';

  // B11 · Notifikasi (membership reminders: B9, B10, B13, B14 are
  // `home` and B12 is `account` with a `?status=` query).
  static const String notifications = 'notifications';

  // B2-0 → B3c · Scan QR, mulai, berjalan, selesai
  static const String chargingScan = 'chargingScan';
  static const String chargingCode = 'chargingCode';
  static const String chargingStart = 'chargingStart';
  static const String chargingSession = 'chargingSession';
  static const String chargingFinished = 'chargingFinished';

  // B5–B8, B15, B20 · Akun & profil
  static const String account = 'account';
  static const String accountEdit = 'accountEdit';
  static const String accountPassword = 'accountPassword';
  static const String accountMotor = 'accountMotor';
  static const String accountDevices = 'accountDevices';

  // + Tambah motor (A4), B16–B18 · Lepas motor, A10 · VIN bekas
  static const String accountMotorAdd = 'accountMotorAdd';
  static const String accountMotorUnlink = 'accountMotorUnlink';
  static const String accountMotorUnlinked = 'accountMotorUnlinked';
  static const String accountMotorUsed = 'accountMotorUsed';

  // A2–A5 · Registrasi
  static const String register = 'register';
  static const String registerVerify = 'registerVerify';
  static const String registerMotor = 'registerMotor';
  static const String registerStatus = 'registerStatus';

  // A6–A7 · Masuk
  static const String login = 'login';
  static const String loginLocked = 'loginLocked';

  // R1–R5 · Lupa password
  static const String forgotPassword = 'forgotPassword';
  static const String forgotPasswordSent = 'forgotPasswordSent';
  static const String resetPassword = 'resetPassword';
  static const String resetPasswordSuccess = 'resetPasswordSuccess';
  static const String resetPasswordInvalid = 'resetPasswordInvalid';
}

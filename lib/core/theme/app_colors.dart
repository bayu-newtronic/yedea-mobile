import 'package:flutter/painting.dart';

/// YADEA Charge palette, taken from the mockup
/// "Mockup aplikasi YADEA EV Charging".
class AppColors {
  AppColors._();

  // Base
  static const Color ink = Color(0xFF17181C);
  static const Color background = Color(0xFFF6F5F3);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFDDDAD5);
  static const Color borderSoft = Color(0xFFE8E5E0);
  static const Color textMuted = Color(0xFF57534E);
  static const Color textSubtle = Color(0xFF78716C);
  static const Color disabledFill = Color(0xFFEFEDEA);

  /// Chevrons on tappable list rows.
  static const Color chevron = Color(0xFFA8A29E);
  static const Color disabledButton = Color(0xFFE7E5E4);
  static const Color prefixFill = Color(0xFFF0EEEA);
  static const Color placeholderFill = Color(0xFFEEEBE6);
  static const Color dashedBorder = Color(0xFFB3ADA5);
  static const Color stepIdle = Color(0xFFD3CFC9);

  // Brand
  static const Color primary = Color(0xFFC2410C);
  static const Color accent = Color(0xFFFF7A1A);
  static const Color primarySoft = Color(0xFFFFF1E6);
  static const Color primarySoftAlt = Color(0xFFFFEDD5);
  static const Color onPrimarySoft = Color(0xFF7C2D12);

  // Dark surfaces (quota card, scanner, start-session header)
  static const Color darkSurface = Color(0xFF26272D);
  static const Color darkTrack = Color(0xFF3A3B42);
  static const Color onDarkMuted = Color(0xFFC2BEB8);
  static const Color onDarkText = Color(0xFFE3E0DB);
  static const Color scannerBackground = Color(0xFF0F1013);
  static const Color scannerLink = Color(0xFFFFB27A);
  static const Color scannerHint = Color(0xFFA8A29E);

  // Charging
  static const Color charging = Color(0xFFEA580C);
  static const Color ringTrack = Color(0xFFE3E0DB);
  static const Color divider = Color(0xFFF0EEEA);
  static const Color voucherText = Color(0xFF9A3412);
  static const Color stop = Color(0xFFB42318);
  static const Color stopSoft = Color(0xFFFEE4E2);

  // Status
  static const Color success = Color(0xFF15803D);
  static const Color successSoft = Color(0xFFDCFCE7);
  static const Color successSurface = Color(0xFFF0FDF4);
  static const Color successBorder = Color(0xFFBBF7D0);
  static const Color onSuccessSurface = Color(0xFF14532D);
  static const Color warning = Color(0xFF854D0E);
  static const Color warningSoft = Color(0xFFFEF3C7);
  static const Color onWarningSoft = Color(0xFF713F12);
  static const Color danger = Color(0xFFB91C1C);
  static const Color dangerSoft = Color(0xFFFEE2E2);
  static const Color dangerSurface = Color(0xFFFEF2F2);
  static const Color dangerBorder = Color(0xFFFECACA);
  static const Color dangerTitle = Color(0xFF991B1B);
  static const Color onDangerSurface = Color(0xFF7F1D1D);
  static const Color info = Color(0xFF1D4ED8);
  static const Color infoSurface = Color(0xFFEFF6FF);
  static const Color infoBorder = Color(0xFFBFDBFE);
  static const Color infoTitle = Color(0xFF1E3A8A);
  static const Color onInfoSurface = Color(0xFF1E40AF);

  /// Body text a step darker than [textMuted] (B16 consequences list).
  static const Color textBody = Color(0xFF44403C);

  // Membership reminders (B9 H-30, B10 H-7, B11, B12)
  static const Color reminderSurface = Color(0xFFFFF7ED);
  static const Color reminderBorder = Color(0xFFFED7AA);
  static const Color amberBorder = Color(0xFFF59E0B);
  static const Color amberSoft = Color(0xFFFDE68A);
  static const Color amberStrong = Color(0xFF92400E);
  static const Color onAmber = Color(0xFF78350F);

  /// Amber text/pill on dark cards ("Berakhir 25 Des 2026", "7 hari lagi").
  static const Color amberAccent = Color(0xFFFCD34D);
}

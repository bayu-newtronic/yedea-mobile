import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:yadea_mobile/core/router/route_names.dart';
import 'package:yadea_mobile/core/utils/app_logger.dart';
import 'package:yadea_mobile/features/account/presentation/pages/account_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/change_password_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/edit_profile_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/motor_detail_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/motor_unlinked_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/register_used_motor_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/unlink_motor_page.dart';
import 'package:yadea_mobile/features/account/presentation/pages/registered_devices_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/forgot_password_sent_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/login_locked_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/login_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/register_motor_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/register_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/register_status_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/register_verify_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/reset_password_page.dart';
import 'package:yadea_mobile/features/auth/presentation/pages/reset_password_result_pages.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/active_session_page.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/home_page.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/manual_code_page.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/scan_qr_page.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/session_finished_page.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/session_history_page.dart';
import 'package:yadea_mobile/features/charging/presentation/pages/start_session_page.dart';
import 'package:yadea_mobile/features/download_test/presentation/pages/download_test_page.dart';
import 'package:yadea_mobile/features/membership/presentation/membership_dummy_data.dart';
import 'package:yadea_mobile/features/membership/presentation/pages/notifications_page.dart';
import 'package:yadea_mobile/features/onboarding/presentation/pages/welcome_page.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    observers: [_LoggingNavigatorObserver()],
    routes: [
      GoRoute(
        path: '/',
        name: RouteNames.welcome,
        builder: (context, state) => const WelcomePage(),
      ),
      // Auth (A2–A7, R1–R5). Kept flat so `goNamed` doesn't rebuild the
      // previous form underneath the destination.
      GoRoute(
        path: '/register',
        name: RouteNames.register,
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/register/verify',
        name: RouteNames.registerVerify,
        builder: (context, state) => const RegisterVerifyPage(),
      ),
      GoRoute(
        path: '/register/motor',
        name: RouteNames.registerMotor,
        builder: (context, state) => const RegisterMotorPage(),
      ),
      GoRoute(
        path: '/register/status',
        name: RouteNames.registerStatus,
        builder: (context, state) => const RegisterStatusPage(),
      ),
      GoRoute(
        path: '/login',
        name: RouteNames.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/login/locked',
        name: RouteNames.loginLocked,
        builder: (context, state) => const LoginLockedPage(),
      ),
      GoRoute(
        path: '/forgot-password',
        name: RouteNames.forgotPassword,
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/forgot-password/sent',
        name: RouteNames.forgotPasswordSent,
        builder: (context, state) => const ForgotPasswordSentPage(),
      ),
      GoRoute(
        path: '/reset-password',
        name: RouteNames.resetPassword,
        builder: (context, state) => const ResetPasswordPage(),
      ),
      GoRoute(
        path: '/reset-password/success',
        name: RouteNames.resetPasswordSuccess,
        builder: (context, state) => const ResetPasswordSuccessPage(),
      ),
      GoRoute(
        path: '/reset-password/invalid',
        name: RouteNames.resetPasswordInvalid,
        builder: (context, state) => const ResetPasswordInvalidPage(),
      ),
      // Home & charging (B1, B2-0 → B3c, B19).
      GoRoute(
        path: '/home',
        name: RouteNames.home,
        builder: (context, state) => HomePage(
          status: MembershipStatus.fromQuery(
            state.uri.queryParameters['status'],
          ),
        ),
      ),
      GoRoute(
        path: '/history',
        name: RouteNames.history,
        builder: (context, state) => const SessionHistoryPage(),
      ),
      GoRoute(
        path: '/notifications',
        name: RouteNames.notifications,
        builder: (context, state) => const NotificationsPage(),
      ),
      GoRoute(
        path: '/charging/scan',
        name: RouteNames.chargingScan,
        builder: (context, state) => const ScanQrPage(),
      ),
      GoRoute(
        path: '/charging/code',
        name: RouteNames.chargingCode,
        builder: (context, state) => const ManualCodePage(),
      ),
      GoRoute(
        path: '/charging/start',
        name: RouteNames.chargingStart,
        builder: (context, state) => const StartSessionPage(),
      ),
      GoRoute(
        path: '/charging/session',
        name: RouteNames.chargingSession,
        builder: (context, state) => const ActiveSessionPage(),
      ),
      GoRoute(
        path: '/charging/finished',
        name: RouteNames.chargingFinished,
        builder: (context, state) => const SessionFinishedPage(),
      ),
      // Account & profile (B5–B7, B15–B18, B20, A10; B8 and B17 are bottom
      // sheets). "+ Tambah" motor reuses A4 without the sign-up step label.
      GoRoute(
        path: '/account',
        name: RouteNames.account,
        builder: (context, state) => AccountPage(
          status: MembershipStatus.fromQuery(
            state.uri.queryParameters['status'],
          ),
        ),
      ),
      GoRoute(
        path: '/account/edit',
        name: RouteNames.accountEdit,
        builder: (context, state) => const EditProfilePage(),
      ),
      GoRoute(
        path: '/account/password',
        name: RouteNames.accountPassword,
        builder: (context, state) => const ChangePasswordPage(),
      ),
      GoRoute(
        path: '/account/motor',
        name: RouteNames.accountMotor,
        builder: (context, state) => const MotorDetailPage(),
      ),
      GoRoute(
        path: '/account/motor/add',
        name: RouteNames.accountMotorAdd,
        builder: (context, state) => const RegisterMotorPage(fromAccount: true),
      ),
      GoRoute(
        path: '/account/motor/unlink',
        name: RouteNames.accountMotorUnlink,
        builder: (context, state) => const UnlinkMotorPage(),
      ),
      GoRoute(
        path: '/account/motor/unlinked',
        name: RouteNames.accountMotorUnlinked,
        builder: (context, state) => const MotorUnlinkedPage(),
      ),
      GoRoute(
        path: '/account/motor/used',
        name: RouteNames.accountMotorUsed,
        builder: (context, state) => const RegisterUsedMotorPage(),
      ),
      GoRoute(
        path: '/account/devices',
        name: RouteNames.accountDevices,
        builder: (context, state) => const RegisteredDevicesPage(),
      ),
      GoRoute(
        path: '/download-test',
        name: 'downloadTest',
        builder: (context, state) => const DownloadTestPage(),
      ),
    ],
    redirect: (context, state) {
      AppLogger.routing('Navigating to ${state.uri}');
      return null;
    },
  );
}

class _LoggingNavigatorObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    AppLogger.routing(
      'didPush: ${_nameOf(route)} (from ${_nameOf(previousRoute)})',
    );
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    AppLogger.routing(
      'didPop: ${_nameOf(route)} (back to ${_nameOf(previousRoute)})',
    );
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    AppLogger.routing('didRemove: ${_nameOf(route)}');
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    AppLogger.routing(
      'didReplace: ${_nameOf(oldRoute)} -> ${_nameOf(newRoute)}',
    );
  }

  String _nameOf(Route<dynamic>? route) => route?.settings.name ?? 'unknown';
}

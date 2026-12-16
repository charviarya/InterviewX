import 'package:flutter/widgets.dart' show ValueKey;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../features/auth/login_screen.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../design_system/widgets/state_views.dart';
import '../../features/interview/interview_room_screen.dart';
import '../../features/report/report_screen.dart';
import '../../features/interview/start_interview_screen.dart';
import '../../features/landing/landing_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/coding/coding_challenge_screen.dart';
import '../../features/coding/coding_list_screen.dart';
import '../../features/admin/admin_screen.dart';
import '../../features/analytics/analytics_screen.dart';
import '../../features/bank/bank_screen.dart';
import '../../features/coach/coach_screen.dart';
import '../../features/history/history_screen.dart';
import '../../features/notifications/notifications_screen.dart';
import '../../features/resume/resume_hub_screen.dart';
import '../../features/settings/security_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/static/static_pages.dart';
import '../../features/shell/app_shell.dart';
import '../api/client.dart';

/// Route table with an authentication guard. Everything under `/app` is
/// protected; the server enforces the same rules independently.
final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/',
    refreshListenable: client.auth.authInfoListenable,
    redirect: (context, state) {
      final signedIn = client.auth.isAuthenticated;
      final path = state.matchedLocation;
      final isProtected = path == '/app' || path.startsWith('/app/');
      if (isProtected && !signedIn) return '/login';
      if (signedIn && path == '/login') return '/app';
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (_, _) => const LandingScreen()),
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/about', builder: (_, _) => const AboutPage()),
      GoRoute(path: '/contact', builder: (_, _) => const ContactPage()),
      GoRoute(path: '/privacy', builder: (_, _) => const PrivacyPage()),
      GoRoute(path: '/terms', builder: (_, _) => const TermsPage()),
      ShellRoute(
        builder: (_, state, child) =>
            AppShell(location: state.matchedLocation, child: child),
        routes: [
          GoRoute(path: '/app', builder: (_, _) => const DashboardScreen()),
          GoRoute(
              path: '/app/interview/new',
              builder: (_, _) => const StartInterviewScreen()),
          GoRoute(
            path: '/app/interview/:id/report',
            builder: (_, state) {
              final id = int.tryParse(state.pathParameters['id'] ?? '');
              if (id == null) {
                return const ErrorState(message: 'That report link is not valid.');
              }
              return ReportScreen(key: ValueKey(id), interviewId: id);
            },
          ),
          GoRoute(
            path: '/app/interview/:id',
            builder: (_, state) {
              final id = int.tryParse(state.pathParameters['id'] ?? '');
              if (id == null) {
                return const ErrorState(message: 'That interview link is not valid.');
              }
              final notice = state.extra;
              return InterviewRoomScreen(
                key: ValueKey(id),
                interviewId: id,
                notice: notice is String ? notice : null,
              );
            },
          ),
          GoRoute(
            path: '/app/resume',
            builder: (_, state) => ResumeHubScreen(
              key: ValueKey(state.uri.queryParameters['tab'] ?? 'resume'),
              initialTab: state.uri.queryParameters['tab'] == 'job' ? 1 : 0,
            ),
          ),
          GoRoute(path: '/app/admin', builder: (_, _) => const AdminScreen()),
          GoRoute(path: '/app/history', builder: (_, _) => const HistoryScreen()),
          GoRoute(path: '/app/analytics', builder: (_, _) => const AnalyticsScreen()),
          GoRoute(path: '/app/coach', builder: (_, _) => const CoachScreen()),
          GoRoute(path: '/app/questions', builder: (_, _) => const BankScreen()),
          GoRoute(
              path: '/app/notifications',
              builder: (_, _) => const NotificationsScreen()),
          GoRoute(path: '/app/coding', builder: (_, _) => const CodingListScreen()),
          GoRoute(
            path: '/app/coding/:id',
            builder: (_, state) {
              final id = int.tryParse(state.pathParameters['id'] ?? '');
              if (id == null) {
                return const ErrorState(message: 'That challenge link is not valid.');
              }
              return CodingChallengeScreen(key: ValueKey(id), challengeId: id);
            },
          ),
          GoRoute(
              path: '/app/profile', builder: (_, _) => const ProfileScreen()),
          GoRoute(
              path: '/app/settings',
              builder: (_, _) => const SettingsScreen()),
          GoRoute(
              path: '/app/security',
              builder: (_, _) => const SecurityScreen()),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

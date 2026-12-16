import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:interviewx/core/voice/speech.dart';
import 'package:interviewx/state/ai_state.dart';
import 'package:interviewx/state/auth_state.dart';
import 'package:interviewx/state/dashboard_state.dart';
import 'package:interviewx/state/notification_state.dart';
import 'package:interviewx/state/profile_state.dart';
import 'package:interviewx/state/resume_state.dart';
import 'package:interviewx/state/theme_state.dart';
import 'package:interviewx_client/interviewx_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

final testUserId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

class FakeAuth extends AuthNotifier {
  final bool signedIn;
  FakeAuth(this.signedIn);
  @override
  bool build() => signedIn;
}

class FakeProfile extends ProfileNotifier {
  final MyProfile? value;
  final List<SettingsUpdateRequest> savedSettings = [];
  FakeProfile(this.value);

  @override
  Future<MyProfile?> build() async => value;

  @override
  Future<void> saveSettings(SettingsUpdateRequest request) async {
    savedSettings.add(request);
    final current = value!;
    state = AsyncData(MyProfile(
      profile: current.profile,
      settings: UserSettings(
        authUserId: testUserId,
        themeMode: request.themeMode,
        notifyInterviewComplete: request.notifyInterviewComplete,
        notifyDailyReminder: request.notifyDailyReminder,
        notifyWeeklySummary: request.notifyWeeklySummary,
        notifyRecommendations: request.notifyRecommendations,
        defaultDurationMinutes: request.defaultDurationMinutes,
        preferredLanguage: request.preferredLanguage,
        allowAiProcessing: request.allowAiProcessing,
      ),
      skills: current.skills,
    ));
  }
}

MyProfile sampleProfile({String name = 'Test User', bool complete = false}) =>
    MyProfile(
      profile: AppUserProfile(
        authUserId: testUserId,
        fullName: name,
        email: 'test@example.com',
        careerInterests: const [],
        targetRole: complete ? 'Backend Developer' : null,
        experienceLevel: complete ? ExperienceLevel.fresher : null,
      ),
      settings: UserSettings(
        authUserId: testUserId,
        themeMode: ThemePreference.system,
        notifyInterviewComplete: true,
        notifyDailyReminder: true,
        notifyWeeklySummary: true,
        notifyRecommendations: true,
        defaultDurationMinutes: 20,
        preferredLanguage: 'en',
        allowAiProcessing: true,
      ),
      skills: const [],
    );

DashboardData emptyDashboard() => DashboardData(
      stats: DashboardStats(
          totalInterviews: 0,
          completedInterviews: 0,
          practiceSeconds: 0,
          questionsAnswered: 0),
      scoreTrend: const [],
      weeklyProgress: const [],
      monthlyProgress: const [],
      recentInterviews: const [],
      recommendations: const [],
      recentActivity: const [],
    );

/// What the server reports when no AI provider is set up.
final noAi = AiStatus(
    configured: false,
    message: 'AI is not set up on this server. Interviews use the built-in question bank.');

/// What the server reports when an AI provider is configured.
final withAi = AiStatus(
    configured: true,
    providerHost: 'api.example-ai.test',
    model: 'example-model',
    message: 'AI is available.');

Future<List<Override>> baseOverrides({
  Map<String, Object> prefs = const {},
  bool signedIn = true,
  MyProfile? profile,
  DashboardData? dashboard,
  FakeProfile? profileNotifier,
  AiStatus? ai,
  List<ResumeView> resumes = const [],
  Override? resumesOverride,
  int unread = 0,
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final sp = await SharedPreferences.getInstance();
  return [
    sharedPreferencesProvider.overrideWithValue(sp),
    authProvider.overrideWith(() => FakeAuth(signedIn)),
    profileProvider.overrideWith(() => profileNotifier ?? FakeProfile(profile)),
    aiStatusProvider.overrideWith((ref) async => ai ?? noAi),
    unreadCountProvider.overrideWith(() => FakeUnread(unread)),
    resumesOverride ?? resumesProvider.overrideWith((ref) async => resumes),
    if (dashboard != null)
      dashboardProvider.overrideWith((ref) async => dashboard),
  ];
}


/// A browser speech recogniser the test drives by hand with [emit].
class FakeRecognizer implements SpeechRecognizerService {
  FakeRecognizer({this.supported = true});

  @override
  final bool supported;
  void Function(RecognizerEvent)? _on;
  int starts = 0;
  int stops = 0;
  int aborts = 0;
  String? lastLocale;

  @override
  void start({required String locale, required void Function(RecognizerEvent) onEvent}) {
    starts++;
    lastLocale = locale;
    _on = onEvent;
  }

  @override
  void stop() => stops++;

  @override
  void abort() {
    aborts++;
    _on = null;
  }

  void emit(RecognizerEvent e) => _on?.call(e);
}

/// A browser speech synthesiser the test drives by hand with [emit].
class FakeSynthesizer implements SpeechSynthesizerService {
  FakeSynthesizer({this.supported = true});

  @override
  final bool supported;
  void Function(SynthesisState)? _on;
  final List<String> spoken = [];
  int pauses = 0;
  int resumes = 0;
  int stops = 0;

  @override
  void speak(String text, {required String locale, required void Function(SynthesisState) onState}) {
    spoken.add(text);
    _on = onState;
  }

  @override
  void pause() => pauses++;

  @override
  void resume() => resumes++;

  @override
  void stop() => stops++;

  void emit(SynthesisState s) => _on?.call(s);
}

/// The notification bell's count without any polling timer.
class FakeUnread extends UnreadCountNotifier {
  final int n;
  FakeUnread(this.n);
  @override
  int build() => n;
  @override
  Future<void> refresh() async {}
}

import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../core/api/client.dart';
import 'auth_state.dart';

/// The signed-in user's profile, settings and skills. Null when signed out.
class ProfileNotifier extends AsyncNotifier<MyProfile?> {
  @override
  Future<MyProfile?> build() async {
    final signedIn = ref.watch(authProvider);
    if (!signedIn) return null;
    return client.profile.getMyProfile();
  }

  MyProfile get _current => state.requireValue!;

  Future<void> refresh() async {
    state = await AsyncValue.guard(() => client.profile.getMyProfile());
  }

  Future<void> saveProfile(ProfileUpdateRequest request) async {
    final profile = await client.profile.updateProfile(request);
    state = AsyncData(_with(profile: profile));
  }

  Future<void> saveSkills(List<SkillInput> skills) async {
    final saved = await client.profile.setSkills(skills);
    state = AsyncData(_with(skills: saved));
  }

  Future<void> saveSettings(SettingsUpdateRequest request) async {
    final settings = await client.profile.updateSettings(request);
    state = AsyncData(_with(settings: settings));
  }

  Future<void> uploadPicture(Uint8List bytes) async {
    final profile = await client.profile
        .uploadProfilePicture(ByteData.sublistView(bytes));
    state = AsyncData(_with(profile: profile));
  }

  Future<void> removePicture() async {
    final profile = await client.profile.removeProfilePicture();
    state = AsyncData(_with(profile: profile));
  }

  /// Saves the theme without touching the other settings.
  Future<void> saveThemePreference(ThemePreference preference) async {
    final current = state.asData?.value;
    if (current == null) return;
    await saveSettings(current.settings.toRequest(themeMode: preference));
  }

  MyProfile _with({
    AppUserProfile? profile,
    UserSettings? settings,
    List<UserSkill>? skills,
  }) =>
      MyProfile(
        profile: profile ?? _current.profile,
        settings: settings ?? _current.settings,
        skills: skills ?? _current.skills,
      );
}

final profileProvider =
    AsyncNotifierProvider<ProfileNotifier, MyProfile?>(ProfileNotifier.new);

extension UserSettingsRequest on UserSettings {
  /// Builds an update request from the stored settings, with optional overrides.
  SettingsUpdateRequest toRequest({
    ThemePreference? themeMode,
    bool? notifyInterviewComplete,
    bool? notifyDailyReminder,
    bool? notifyWeeklySummary,
    bool? notifyRecommendations,
    int? defaultDurationMinutes,
    String? preferredLanguage,
    bool? allowAiProcessing,
  }) =>
      SettingsUpdateRequest(
        themeMode: themeMode ?? this.themeMode,
        notifyInterviewComplete:
            notifyInterviewComplete ?? this.notifyInterviewComplete,
        notifyDailyReminder: notifyDailyReminder ?? this.notifyDailyReminder,
        notifyWeeklySummary: notifyWeeklySummary ?? this.notifyWeeklySummary,
        notifyRecommendations:
            notifyRecommendations ?? this.notifyRecommendations,
        defaultDurationMinutes:
            defaultDurationMinutes ?? this.defaultDurationMinutes,
        preferredLanguage: preferredLanguage ?? this.preferredLanguage,
        allowAiProcessing: allowAiProcessing ?? this.allowAiProcessing,
      );
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart' as api;
import 'package:shared_preferences/shared_preferences.dart';

import 'auth_state.dart';
import 'profile_state.dart';

/// Provided in `main()` after SharedPreferences has loaded.
final sharedPreferencesProvider =
    Provider<SharedPreferences>((ref) => throw UnimplementedError());

ThemeMode themeModeFromPreference(api.ThemePreference p) => switch (p) {
      api.ThemePreference.light => ThemeMode.light,
      api.ThemePreference.dark => ThemeMode.dark,
      api.ThemePreference.system => ThemeMode.system,
    };

api.ThemePreference preferenceFromThemeMode(ThemeMode m) => switch (m) {
      ThemeMode.light => api.ThemePreference.light,
      ThemeMode.dark => api.ThemePreference.dark,
      ThemeMode.system => api.ThemePreference.system,
    };

/// Single source of truth for light / dark / system. The choice is stored
/// locally (so it applies before sign-in and on reload) and, for signed-in
/// users, in their account settings so it follows them across devices.
class ThemeModeNotifier extends Notifier<ThemeMode> {
  static const _key = 'theme_mode';

  SharedPreferences get _prefs => ref.read(sharedPreferencesProvider);

  @override
  ThemeMode build() {
    final stored = _prefs.getString(_key);
    return ThemeMode.values.firstWhere(
      (m) => m.name == stored,
      orElse: () => ThemeMode.system,
    );
  }

  /// Called when the user picks a mode in the UI.
  Future<void> setMode(ThemeMode mode) async {
    state = mode;
    await _prefs.setString(_key, mode.name);
    if (ref.read(authProvider)) {
      try {
        await ref
            .read(profileProvider.notifier)
            .saveThemePreference(preferenceFromThemeMode(mode));
      } catch (_) {
        // The local choice still applies; it syncs on the next change.
      }
    }
  }

  /// Called once per sign-in with the account's stored preference.
  ///
  /// The account wins when it holds an explicit choice (light or dark), so the
  /// theme follows the user across devices. A brand-new account still has the
  /// default "system"; in that case a choice the visitor already made on this
  /// device is kept and saved to the account instead of being thrown away.
  Future<void> syncOnSignIn(api.ThemePreference account) async {
    final accountMode = themeModeFromPreference(account);
    if (accountMode == state) return;
    if (account == api.ThemePreference.system && state != ThemeMode.system) {
      try {
        await ref
            .read(profileProvider.notifier)
            .saveThemePreference(preferenceFromThemeMode(state));
      } catch (_) {
        // Keep the local choice; it syncs on the next change.
      }
      return;
    }
    state = accountMode;
    await _prefs.setString(_key, accountMode.name);
  }
}

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

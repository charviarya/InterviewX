import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interviewx/design_system/app_theme.dart';
import 'package:interviewx/design_system/widgets/theme_toggle.dart';
import 'package:interviewx/state/profile_state.dart';
import 'package:interviewx/state/theme_state.dart';
import 'package:interviewx_client/interviewx_client.dart' as api;
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fakes.dart';

class _App extends ConsumerWidget {
  const _App();
  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp(
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        themeMode: ref.watch(themeModeProvider),
        home: const Scaffold(body: Center(child: ThemeToggleButton())),
      );
}

Brightness _brightness(WidgetTester t) =>
    Theme.of(t.element(find.byType(ThemeToggleButton))).brightness;

void main() {
  group('theme mapping', () {
    test('account preference maps to ThemeMode and back without reversing', () {
      for (final p in api.ThemePreference.values) {
        expect(preferenceFromThemeMode(themeModeFromPreference(p)), p);
      }
      expect(themeModeFromPreference(api.ThemePreference.dark), ThemeMode.dark);
      expect(themeModeFromPreference(api.ThemePreference.light), ThemeMode.light);
    });
  });

  group('ThemeModeNotifier', () {
    test('defaults to system when nothing is stored', () async {
      final c = ProviderContainer(overrides: await baseOverrides(signedIn: false));
      addTearDown(c.dispose);
      expect(c.read(themeModeProvider), ThemeMode.system);
    });

    test('restores a stored choice after a restart', () async {
      final c = ProviderContainer(
          overrides: await baseOverrides(prefs: {'theme_mode': 'light'}, signedIn: false));
      addTearDown(c.dispose);
      expect(c.read(themeModeProvider), ThemeMode.light);
    });

    test('setMode persists locally', () async {
      final c = ProviderContainer(overrides: await baseOverrides(signedIn: false));
      addTearDown(c.dispose);
      await c.read(themeModeProvider.notifier).setMode(ThemeMode.dark);
      expect(c.read(themeModeProvider), ThemeMode.dark);
      expect((await SharedPreferences.getInstance()).getString('theme_mode'), 'dark');
    });

    test('signed-in change is also saved to the account settings', () async {
      final fake = FakeProfile(sampleProfile());
      final c = ProviderContainer(
          overrides: await baseOverrides(profileNotifier: fake));
      addTearDown(c.dispose);
      await c.read(profileProvider.future);
      await c.read(themeModeProvider.notifier).setMode(ThemeMode.dark);
      expect(fake.savedSettings.single.themeMode, api.ThemePreference.dark);
      // Other settings are carried over untouched.
      expect(fake.savedSettings.single.defaultDurationMinutes, 20);
    });

    test('sign-in adopts an explicit account theme', () async {
      final fake = FakeProfile(sampleProfile());
      final c = ProviderContainer(
          overrides: await baseOverrides(prefs: {'theme_mode': 'dark'}, profileNotifier: fake));
      addTearDown(c.dispose);
      await c.read(profileProvider.future);
      await c.read(themeModeProvider.notifier).syncOnSignIn(api.ThemePreference.light);
      expect(c.read(themeModeProvider), ThemeMode.light);
      expect(fake.savedSettings, isEmpty); // nothing needs saving
      expect((await SharedPreferences.getInstance()).getString('theme_mode'), 'light');
    });

    test('sign-in keeps a visitor choice when the account is still on system',
        () async {
      final fake = FakeProfile(sampleProfile());
      final c = ProviderContainer(
          overrides: await baseOverrides(prefs: {'theme_mode': 'light'}, profileNotifier: fake));
      addTearDown(c.dispose);
      await c.read(profileProvider.future);
      await c.read(themeModeProvider.notifier).syncOnSignIn(api.ThemePreference.system);
      expect(c.read(themeModeProvider), ThemeMode.light);
      expect(fake.savedSettings.single.themeMode, api.ThemePreference.light);
    });

    test('sign-in with system on both sides changes nothing', () async {
      final fake = FakeProfile(sampleProfile());
      final c = ProviderContainer(overrides: await baseOverrides(profileNotifier: fake));
      addTearDown(c.dispose);
      await c.read(profileProvider.future);
      await c.read(themeModeProvider.notifier).syncOnSignIn(api.ThemePreference.system);
      expect(c.read(themeModeProvider), ThemeMode.system);
      expect(fake.savedSettings, isEmpty);
    });
  });

  group('ThemeToggleButton', () {
    testWidgets('switches the whole interface between dark and light',
        (tester) async {
      final overrides =
          await baseOverrides(prefs: {'theme_mode': 'dark'}, signedIn: false);
      await tester.pumpWidget(ProviderScope(overrides: overrides, child: const _App()));
      expect(_brightness(tester), Brightness.dark);
      // In dark mode the button offers the light theme (not the reverse).
      expect(find.byTooltip('Switch to light theme'), findsOneWidget);
      expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);

      await tester.tap(find.byType(ThemeToggleButton));
      await tester.pumpAndSettle();
      expect(_brightness(tester), Brightness.light);
      expect(find.byTooltip('Switch to dark theme'), findsOneWidget);
      expect(find.byIcon(Icons.dark_mode_outlined), findsOneWidget);

      await tester.tap(find.byType(ThemeToggleButton));
      await tester.pumpAndSettle();
      expect(_brightness(tester), Brightness.dark);
    });
  });

  group('buildTheme', () {
    test('light and dark differ in background and carry the palette extension', () {
      final light = buildTheme(Brightness.light);
      final dark = buildTheme(Brightness.dark);
      expect(light.scaffoldBackgroundColor, isNot(dark.scaffoldBackgroundColor));
      expect(light.extension<AppPalette>(), isNotNull);
      expect(dark.extension<AppPalette>(), isNotNull);
      expect(light.brightness, Brightness.light);
      expect(dark.brightness, Brightness.dark);
    });
  });
}

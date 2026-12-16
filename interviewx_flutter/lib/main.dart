import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/api/client.dart';
import 'core/router/app_router.dart';
import 'design_system/app_theme.dart';
import 'state/profile_state.dart';
import 'state/theme_state.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  await initializeClient();
  runApp(ProviderScope(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    child: const InterviewXApp(),
  ));
}

class InterviewXApp extends ConsumerWidget {
  const InterviewXApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // When a user signs in, reconcile the device theme with their account once.
    ref.listen(profileProvider, (previous, next) {
      final before = previous?.asData?.value?.profile.id;
      final now = next.asData?.value;
      if (now != null && now.profile.id != before) {
        ref.read(themeModeProvider.notifier).syncOnSignIn(now.settings.themeMode);
      }
    });

    return MaterialApp.router(
      title: 'InterviewX',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: ref.watch(themeModeProvider),
      routerConfig: ref.watch(routerProvider),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/errors/error_text.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/app_dropdown.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/section_header.dart';
import '../../design_system/widgets/state_views.dart';
import '../../state/profile_state.dart';
import '../../state/theme_state.dart';
import 'demo_card.dart';

const _languages = {
  'en': 'English',
  'hi': 'Hindi',
  'es': 'Spanish',
  'fr': 'French',
  'de': 'German',
  'pt': 'Portuguese',
};
const _durations = [10, 20, 30, 45];

/// Appearance and preferences. Every control saves immediately and persists
/// in the account, so it survives sign-out and reload.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _save(
      BuildContext context, WidgetRef ref, SettingsUpdateRequest request) async {
    try {
      await ref.read(profileProvider.notifier).saveSettings(request);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    final mode = ref.watch(themeModeProvider);

    return profile.when(
      loading: () => const LoadingState(),
      error: (e, _) => ErrorState(
          message: friendlyError(e),
          onRetry: () => ref.read(profileProvider.notifier).refresh()),
      data: (me) {
        if (me == null) return const SizedBox.shrink();
        final s = me.settings;
        Widget toggle(String title, String subtitle, bool value,
                SettingsUpdateRequest Function(bool) build) =>
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(title),
              subtitle: Text(subtitle),
              value: value,
              onChanged: (v) => _save(context, ref, build(v)),
            );

        return PageBody(maxWidth: 760, children: [
          Text('Settings',
              style: context.text.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: Gaps.lg),
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SectionHeader(
                  title: 'Appearance', subtitle: 'Applies to the whole app'),
              const SizedBox(height: Gaps.md),
              SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(
                      value: ThemeMode.light,
                      icon: Icon(Icons.light_mode_outlined),
                      label: Text('Light')),
                  ButtonSegment(
                      value: ThemeMode.dark,
                      icon: Icon(Icons.dark_mode_outlined),
                      label: Text('Dark')),
                  ButtonSegment(
                      value: ThemeMode.system,
                      icon: Icon(Icons.brightness_auto_outlined),
                      label: Text('System')),
                ],
                selected: {mode},
                onSelectionChanged: (m) =>
                    ref.read(themeModeProvider.notifier).setMode(m.first),
              ),
            ]),
          ),
          const SizedBox(height: Gaps.lg),
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SectionHeader(
                  title: 'Interview preferences',
                  subtitle: 'Used as defaults when you start an interview'),
              const SizedBox(height: Gaps.md),
              AppDropdown<int>(
                label: 'Default interview duration',
                value: _durations.contains(s.defaultDurationMinutes)
                    ? s.defaultDurationMinutes
                    : null,
                items: _durations,
                labelOf: (m) => '$m minutes',
                onChanged: (v) => v == null
                    ? null
                    : _save(context, ref, s.toRequest(defaultDurationMinutes: v)),
              ),
              const SizedBox(height: Gaps.md),
              AppDropdown<String>(
                label: 'Preferred interview language',
                value: _languages.containsKey(s.preferredLanguage)
                    ? s.preferredLanguage
                    : null,
                items: _languages.keys.toList(),
                labelOf: (k) => _languages[k]!,
                onChanged: (v) => v == null
                    ? null
                    : _save(context, ref, s.toRequest(preferredLanguage: v)),
              ),
            ]),
          ),
          const SizedBox(height: Gaps.lg),
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SectionHeader(title: 'Notifications'),
              const SizedBox(height: Gaps.sm),
              toggle('Interview completed', 'When a report is ready',
                  s.notifyInterviewComplete,
                  (v) => s.toRequest(notifyInterviewComplete: v)),
              toggle('Daily practice reminder', 'A nudge to practise each day',
                  s.notifyDailyReminder, (v) => s.toRequest(notifyDailyReminder: v)),
              toggle('Weekly progress summary', 'A recap of your week',
                  s.notifyWeeklySummary, (v) => s.toRequest(notifyWeeklySummary: v)),
              toggle('New recommendations', 'When new practice is suggested',
                  s.notifyRecommendations,
                  (v) => s.toRequest(notifyRecommendations: v)),
            ]),
          ),
          const SizedBox(height: Gaps.lg),
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SectionHeader(title: 'Data and privacy'),
              const SizedBox(height: Gaps.sm),
              toggle(
                  'Allow AI processing',
                  'Lets your answers be sent to the configured AI provider for questions and feedback. '
                      'Turn off to use built-in question-bank practice only.',
                  s.allowAiProcessing,
                  (v) => s.toRequest(allowAiProcessing: v)),
            ]),
          ),
          const SizedBox(height: Gaps.lg),
          const DemoCard(),
        ]);
      },
    );
  }
}

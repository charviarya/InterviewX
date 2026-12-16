import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors/error_text.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/confirm_dialog.dart';
import '../../design_system/widgets/section_header.dart';
import '../../state/analytics_state.dart';
import '../../state/coach_state.dart';
import '../../state/dashboard_state.dart';
import '../../state/demo_state.dart';
import '../../state/history_state.dart';

/// Loads or removes one clearly labelled sample interview, so analytics,
/// history and the coach can be explored before any real practice.
class DemoCard extends ConsumerStatefulWidget {
  const DemoCard({super.key});

  @override
  ConsumerState<DemoCard> createState() => _DemoCardState();
}

class _DemoCardState extends ConsumerState<DemoCard> {
  bool _busy = false;
  String? _message;

  void _refreshEverything() {
    ref.invalidate(demoLoadedProvider);
    ref.invalidate(dashboardProvider);
    ref.invalidate(historyProvider);
    ref.invalidate(analyticsProvider);
    ref.invalidate(coachProvider);
  }

  Future<void> _run(Future<void> Function() action, String done) async {
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      await action();
      _refreshEverything();
      if (mounted) setState(() => _message = done);
    } catch (e) {
      if (mounted) setState(() => _message = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(demoRepositoryProvider);
    final loaded = ref.watch(demoLoadedProvider).asData?.value;
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionHeader(title: 'Demo data'),
        const SizedBox(height: Gaps.sm),
        Text(
          'Adds one sample interview with scores and a report so you can look around '
          'the analytics, history and coach. It is labelled "[Demo sample]" and marked as '
          'demo data everywhere: it is not your own practice and not AI output. While it is '
          'loaded its scores count in your analytics (the page says so); remove it to see only your own.',
          style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant),
        ),
        const SizedBox(height: Gaps.md),
        if (loaded == true)
          AppButton(
            label: 'Remove demo data',
            icon: Icons.delete_outline,
            variant: AppButtonVariant.secondary,
            loading: _busy,
            onPressed: _busy
                ? null
                : () async {
                    final ok = await showConfirmDialog(
                      context,
                      title: 'Remove the demo data?',
                      message: 'Only the sample interview is deleted. Your own interviews stay.',
                      confirmLabel: 'Remove',
                      destructive: true,
                    );
                    if (ok) await _run(() async => repo.remove(), 'Demo data removed.');
                  },
          )
        else
          AppButton(
            label: 'Load demo data',
            icon: Icons.science_outlined,
            loading: _busy,
            onPressed: loaded == null || _busy
                ? null
                : () => _run(repo.load, 'Demo data loaded. Open History or Analytics to see it.'),
          ),
        if (_message != null) ...[
          const SizedBox(height: Gaps.sm),
          Text(_message!, style: context.text.bodyMedium),
        ],
      ]),
    );
  }
}

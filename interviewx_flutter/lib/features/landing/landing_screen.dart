import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../core/api/client.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/app_card.dart';
import 'public_layout.dart';

class LandingScreen extends ConsumerStatefulWidget {
  const LandingScreen({super.key});

  @override
  ConsumerState<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends ConsumerState<LandingScreen> {
  final _home = GlobalKey();
  final _features = GlobalKey();
  final _how = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx,
          duration: const Duration(milliseconds: 450), curve: Curves.easeOutCubic);
    }
  }

  void _start() =>
      context.go(client.auth.isAuthenticated ? '/app' : '/login');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PublicNavBar(links: [
        NavLink('Home', () => _scrollTo(_home)),
        NavLink('Features', () => _scrollTo(_features)),
        NavLink('How It Works', () => _scrollTo(_how)),
      ]),
      body: SingleChildScrollView(
        child: Column(children: [
          _Section(key: _home, child: _Hero(onStart: _start, onExplore: () => _scrollTo(_features))),
          _Section(key: _features, child: const _Features()),
          _Section(key: _how, child: const _HowItWorks()),
          const _Section(child: _Benefits()),
          _Section(child: _FinalCta(onStart: _start)),
          const PublicFooter(),
        ]),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final Widget child;
  const _Section({super.key, required this.child});

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.symmetric(
            horizontal: context.pagePadding, vertical: Gaps.xxl),
        child: Center(
          child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200), child: child),
        ),
      );
}

class _Heading extends StatelessWidget {
  final String title;
  final String subtitle;
  const _Heading(this.title, this.subtitle);

  @override
  Widget build(BuildContext context) => Column(children: [
        Text(title,
            textAlign: TextAlign.center,
            style: context.text.headlineMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: Gaps.sm),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(subtitle,
              textAlign: TextAlign.center,
              style: context.text.bodyLarge
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
        ),
        const SizedBox(height: Gaps.xl),
      ]);
}

class _Hero extends StatelessWidget {
  final VoidCallback onStart;
  final VoidCallback onExplore;
  const _Hero({required this.onStart, required this.onExplore});

  @override
  Widget build(BuildContext context) {
    final wide = context.screenWidth >= 980;
    final copy = Column(
      crossAxisAlignment: wide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Text('Your Next Interview.\nYour Best Performance.',
            textAlign: wide ? TextAlign.start : TextAlign.center,
            style: (context.isMobile ? context.text.displaySmall : context.text.displayMedium)
                ?.copyWith(fontWeight: FontWeight.w800, height: 1.1, letterSpacing: -1)),
        const SizedBox(height: Gaps.md),
        Text(
          'Practice smarter with AI-powered mock interviews, personalized feedback, and real-time performance insights.',
          textAlign: wide ? TextAlign.start : TextAlign.center,
          style: context.text.titleMedium?.copyWith(
              color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w400),
        ),
        const SizedBox(height: Gaps.lg),
        Wrap(
          spacing: Gaps.md,
          runSpacing: Gaps.sm,
          alignment: wide ? WrapAlignment.start : WrapAlignment.center,
          children: [
            AppButton(label: 'Start Practicing', icon: Icons.arrow_forward, onPressed: onStart),
            AppButton(
                label: 'Explore Features',
                variant: AppButtonVariant.secondary,
                onPressed: onExplore),
          ],
        ),
      ],
    );
    return wide
        ? Row(children: [
            Expanded(flex: 5, child: copy),
            const SizedBox(width: Gaps.xxl),
            const Expanded(flex: 4, child: _InterviewPreview()),
          ])
        : Column(children: [copy, const SizedBox(height: Gaps.xl), const _InterviewPreview()]);
  }
}

/// Static illustration of the interview room. It is labelled as a preview so
/// nobody mistakes the sample question for real data.
class _InterviewPreview extends StatelessWidget {
  const _InterviewPreview();

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return AppCard(
      gradient: true,
      padding: const EdgeInsets.all(Gaps.lg),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          CircleAvatar(
              radius: 18,
              backgroundColor: p.gradientStart,
              child: const Icon(Icons.smart_toy_outlined, color: Colors.white, size: 20)),
          const SizedBox(width: Gaps.sm),
          Text('AI interviewer', style: context.text.titleSmall),
          const Spacer(),
          Text('Question 3 of 10',
              style: context.text.labelMedium
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
        ]),
        const SizedBox(height: Gaps.md),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: const LinearProgressIndicator(value: 0.3, minHeight: 6),
        ),
        const SizedBox(height: Gaps.md),
        Container(
          padding: const EdgeInsets.all(Gaps.md),
          decoration: BoxDecoration(
              color: context.palette.surfaceRaised,
              borderRadius: BorderRadius.circular(Radii.md)),
          child: Text(
              'Explain the difference between authentication and authorization.',
              style: context.text.bodyLarge),
        ),
        const SizedBox(height: Gaps.md),
        Container(
          padding: const EdgeInsets.all(Gaps.md),
          decoration: BoxDecoration(
              border: Border.all(color: context.colors.outlineVariant),
              borderRadius: BorderRadius.circular(Radii.md)),
          child: Row(children: [
            Expanded(
                child: Text('Type or speak your answer…',
                    style: TextStyle(color: context.colors.onSurfaceVariant))),
            Icon(Icons.mic_none, color: context.colors.primary),
          ]),
        ),
        const SizedBox(height: Gaps.sm),
        Text('Illustrative preview',
            style: context.text.labelSmall
                ?.copyWith(color: context.colors.onSurfaceVariant)),
      ]),
    );
  }
}

class _Features extends StatelessWidget {
  const _Features();

  static const _items = [
    (Icons.psychology_outlined, 'AI Mock Interviews',
        'Realistic interviews that adapt to your role, level and difficulty, with follow-ups based on what you actually said.'),
    (Icons.mic_none, 'Voice-Based Practice',
        'Answer by speaking when your browser supports it, with a clear fallback to typing when it does not.'),
    (Icons.code, 'Technical Interview Preparation',
        'Practise topics from DSA and databases to operating systems, networks and cloud.'),
    (Icons.description_outlined, 'Resume-Based Questions',
        'Upload your resume and get questions drawn from your own projects and experience.'),
    (Icons.fact_check_outlined, 'Instant AI Feedback',
        'Scores against a defined rubric, what you missed, and an example of a stronger answer.'),
    (Icons.insights_outlined, 'Performance Analytics',
        'Track progress over time and see your strongest and weakest topics.'),
  ];

  @override
  Widget build(BuildContext context) {
    final cols = context.isMobile ? 1 : (context.isTablet ? 2 : 3);
    return Column(children: [
      const _Heading('Everything you need to prepare',
          'One place to practise, get feedback and see yourself improve.'),
      LayoutBuilder(builder: (context, c) {
        const gap = Gaps.md;
        final w = (c.maxWidth - gap * (cols - 1)) / cols;
        return Wrap(spacing: gap, runSpacing: gap, children: [
          for (final f in _items)
            SizedBox(
              width: w,
              child: AppCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: context.colors.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(Radii.md)),
                    child: Icon(f.$1, color: context.colors.primary),
                  ),
                  const SizedBox(height: Gaps.md),
                  Text(f.$2, style: context.text.titleMedium),
                  const SizedBox(height: Gaps.sm),
                  Text(f.$3,
                      style: context.text.bodyMedium
                          ?.copyWith(color: context.colors.onSurfaceVariant)),
                ]),
              ),
            ),
        ]);
      }),
    ]);
  }
}

class _HowItWorks extends StatelessWidget {
  const _HowItWorks();

  static const _steps = [
    ('Create your profile', 'Tell us your target role, experience and skills.'),
    ('Configure your interview', 'Pick type, difficulty, length and how you want to answer.'),
    ('Practice with AI', 'Answer questions, get follow-ups, take your time.'),
    ('Analyze your performance', 'Review scores, gaps and a plan for what to study next.'),
  ];

  @override
  Widget build(BuildContext context) {
    final cols = context.isMobile ? 1 : (context.isTablet ? 2 : 4);
    return Column(children: [
      const _Heading('How it works', 'From sign-up to useful feedback in four steps.'),
      LayoutBuilder(builder: (context, c) {
        const gap = Gaps.md;
        final w = (c.maxWidth - gap * (cols - 1)) / cols;
        return Wrap(spacing: gap, runSpacing: gap, children: [
          for (var i = 0; i < _steps.length; i++)
            SizedBox(
              width: w,
              child: AppCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Step ${i + 1}',
                      style: context.text.labelLarge
                          ?.copyWith(color: context.colors.primary)),
                  const SizedBox(height: Gaps.sm),
                  Text(_steps[i].$1, style: context.text.titleMedium),
                  const SizedBox(height: Gaps.sm),
                  Text(_steps[i].$2,
                      style: context.text.bodyMedium
                          ?.copyWith(color: context.colors.onSurfaceVariant)),
                ]),
              ),
            ),
        ]);
      }),
    ]);
  }
}

class _Benefits extends StatelessWidget {
  const _Benefits();

  static const _items = [
    ('Practise on your schedule', 'No scheduling, no judgement. Repeat a question until it feels natural.'),
    ('Feedback you can act on', 'Every score comes with the reasons behind it and concrete next steps.'),
    ('Your data stays yours', 'Interviews and resumes are private to your account and deletable at any time.'),
    ('Honest about AI', 'You always see whether feedback came from the AI or from a built-in question bank.'),
  ];

  @override
  Widget build(BuildContext context) {
    final cols = context.isMobile ? 1 : 2;
    return Column(children: [
      const _Heading('Why practise with InterviewX', 'Built to help you improve, not to flatter you.'),
      LayoutBuilder(builder: (context, c) {
        const gap = Gaps.md;
        final w = (c.maxWidth - gap * (cols - 1)) / cols;
        return Wrap(spacing: gap, runSpacing: gap, children: [
          for (final b in _items)
            SizedBox(
              width: w,
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.check_circle_outline, color: context.palette.success),
                const SizedBox(width: Gaps.sm),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(b.$1, style: context.text.titleSmall),
                    const SizedBox(height: 2),
                    Text(b.$2,
                        style: context.text.bodyMedium
                            ?.copyWith(color: context.colors.onSurfaceVariant)),
                  ]),
                ),
              ]),
            ),
        ]);
      }),
    ]);
  }
}

class _FinalCta extends StatelessWidget {
  final VoidCallback onStart;
  const _FinalCta({required this.onStart});

  @override
  Widget build(BuildContext context) => AppCard(
        gradient: true,
        padding: const EdgeInsets.all(Gaps.xl),
        child: Column(children: [
          Text('Ready for your next interview?',
              textAlign: TextAlign.center,
              style: context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: Gaps.sm),
          Text('Create a free account and run your first practice session.',
              textAlign: TextAlign.center,
              style: context.text.bodyLarge
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
          const SizedBox(height: Gaps.lg),
          AppButton(label: 'Start Practicing', onPressed: onStart),
        ]),
      );
}

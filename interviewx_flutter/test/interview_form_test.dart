import 'package:flutter_test/flutter_test.dart';
import 'package:interviewx/core/constants/interview_options.dart';
import 'package:interviewx/features/interview/interview_clock.dart';
import 'package:interviewx/features/interview/interview_form.dart';
import 'package:interviewx_client/interviewx_client.dart';

import 'support/fakes.dart';

void main() {
  group('InterviewForm validation', () {
    test('the defaults are valid', () {
      expect(const InterviewForm().validate(), isNull);
    });

    test('a custom role must be filled in', () {
      const f = InterviewForm(roleChoice: 'Custom Role', customRole: '  ');
      expect(f.validate(), contains('job role'));
      expect(f.copyWith(customRole: 'SRE').validate(), isNull);
      expect(f.copyWith(customRole: 'SRE').jobRole, 'SRE');
    });

    test('a custom question count must be a number within range', () {
      const base = InterviewForm(questionPreset: null, duration: 45);
      expect(base.validate(), contains('how many questions'));
      expect(base.copyWith(customCount: 'abc').validate(), contains('how many'));
      expect(base.copyWith(customCount: '0').validate(), contains('between 1 and 30'));
      expect(base.copyWith(customCount: '31').validate(), contains('between 1 and 30'));
      expect(base.copyWith(customCount: '12').validate(), isNull);
      expect(base.copyWith(customCount: '12').questionCount, 12);
    });

    test('too many questions for the chosen time is rejected with a hint', () {
      const f = InterviewForm(duration: 10, questionPreset: null, customCount: '20');
      expect(f.validate(), contains('too many for 10 minutes'));
      expect(f.validate(), contains('at most 15'));
      expect(maxQuestionsForDuration(10), 15);
      expect(maxQuestionsForDuration(45), 30);
    });

    test('a very long job description is rejected', () {
      final f = const InterviewForm().copyWith(jobDescription: 'x' * 8001);
      expect(f.validate(), contains('job description'));
    });
  });

  group('InterviewForm to config', () {
    test('builds the request the server expects', () {
      final c = const InterviewForm(
        roleChoice: 'Backend Developer',
        type: InterviewType.technical,
        difficulty: Difficulty.advanced,
        duration: 30,
        questionPreset: 10,
        subjects: {'SQL', 'Java'},
        jobDescription: '  Build APIs  ',
      ).toConfig();
      expect(c.jobRole, 'Backend Developer');
      expect(c.durationMinutes, 30);
      expect(c.questionCount, 10);
      expect(c.subjects.toSet(), {'SQL', 'Java'});
      expect(c.jobDescription, 'Build APIs');
      expect(c.answerMode, AnswerMode.text);
    });

    test('subjects are dropped for interview types that do not use them', () {
      final c = const InterviewForm(type: InterviewType.hr, subjects: {'SQL'}).toConfig();
      expect(c.subjects, isEmpty);
      final m = const InterviewForm(type: InterviewType.mixed, subjects: {'SQL'}).toConfig();
      expect(m.subjects, ['SQL']);
    });

    test('never asks for AI features the server said it cannot provide', () {
      const f = InterviewForm(useAi: true, followUps: true);
      final off = f.toConfig();
      expect(off.useAi, isFalse);
      expect(off.followUpsEnabled, isFalse);
      final on = f.toConfig(aiAvailable: true);
      expect(on.useAi, isTrue);
      expect(on.followUpsEnabled, isTrue);
      final partly = const InterviewForm(useAi: false, followUps: true).toConfig(aiAvailable: true);
      expect(partly.useAi, isFalse);
      expect(partly.followUpsEnabled, isTrue);
    });

    test('a blank job description becomes null', () {
      expect(const InterviewForm(jobDescription: '   ').toConfig().jobDescription, isNull);
    });
  });

  group('InterviewForm.fromProfile', () {
    test('uses the profile role, experience and default duration', () {
      final me = sampleProfile(complete: true); // Backend Developer / fresher
      final f = InterviewForm.fromProfile(me);
      expect(f.roleChoice, 'Backend Developer');
      expect(f.experience, ExperienceLevel.fresher);
      expect(f.duration, 20);
    });

    test('an unlisted target role becomes a custom role', () {
      final me = sampleProfile();
      me.profile.targetRole = 'Site Reliability Engineer';
      final f = InterviewForm.fromProfile(me);
      expect(f.roleChoice, 'Custom Role');
      expect(f.jobRole, 'Site Reliability Engineer');
    });
  });

  group('InterviewClock', () {
    test('counts up while running and is frozen while paused', () {
      var now = DateTime(2026, 1, 1, 12);
      final clock = InterviewClock(now: () => now);
      clock.sync(100, running: true);
      now = now.add(const Duration(seconds: 30));
      expect(clock.elapsed, 130);

      clock.sync(130, running: false); // paused
      now = now.add(const Duration(minutes: 10));
      expect(clock.elapsed, 130);

      clock.sync(130, running: true); // resumed
      now = now.add(const Duration(seconds: 5));
      expect(clock.elapsed, 135);
    });

    test('formats time as m:ss or h:mm:ss', () {
      expect(formatClock(0), '0:00');
      expect(formatClock(75), '1:15');
      expect(formatClock(1200), '20:00');
      expect(formatClock(3725), '1:02:05');
      expect(formatClock(-5), '0:00');
    });
  });
}

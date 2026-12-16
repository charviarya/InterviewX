import '../../generated/protocol.dart';
import '../common/app_errors.dart';
import '../common/validators.dart';
import 'question_bank_seed.dart';

/// Validates and normalises an [InterviewConfig]. The Flutter form checks the
/// same rules for convenience, but this is the authority.
class InterviewValidator {
  static const allowedDurations = [10, 20, 30, 45];
  static const maxQuestions = 30;
  static const minSecondsPerQuestion = 40;

  /// Largest question count that still leaves a sensible time per question.
  static int maxQuestionsFor(int durationMinutes) =>
      (durationMinutes * 60 ~/ minSecondsPerQuestion).clamp(1, maxQuestions);

  static InterviewConfig validate(InterviewConfig c) {
    final role = Validators.requiredText(c.jobRole, 'Job role', max: 80);

    if (!allowedDurations.contains(c.durationMinutes)) {
      throw Errors.validation(
          'Choose an interview duration of ${allowedDurations.join(', ')} minutes.');
    }
    if (c.questionCount < 1 || c.questionCount > maxQuestions) {
      throw Errors.validation(
          'The number of questions must be between 1 and $maxQuestions.');
    }
    final limit = maxQuestionsFor(c.durationMinutes);
    if (c.questionCount > limit) {
      throw Errors.validation(
          '${c.questionCount} questions is too many for ${c.durationMinutes} minutes. '
          'Choose at most $limit or a longer duration.');
    }

    final subjects = <String>[];
    for (final raw in c.subjects) {
      final s = raw.trim();
      if (s.isEmpty || subjects.contains(s)) continue;
      if (!technicalSubjects.contains(s)) {
        throw Errors.validation('Unknown subject: $s.');
      }
      subjects.add(s);
    }

    return InterviewConfig(
      jobRole: role,
      experienceLevel: c.experienceLevel,
      interviewType: c.interviewType,
      difficulty: c.difficulty,
      durationMinutes: c.durationMinutes,
      questionCount: c.questionCount,
      answerMode: c.answerMode,
      subjects: subjects,
      jobDescription:
          Validators.optionalText(c.jobDescription, 'Job description', max: 8000),
      // Ownership of the resume is checked by the service, which has the user.
      resumeId: c.resumeId,
      useAi: c.useAi,
      // Whether follow-ups can run depends on the AI provider, so the service
      // checks that. Speech input and output happen in the user's browser, which
      // the server cannot see; the app offers them only where the browser has
      // them and the room falls back to typing when they fail.
      followUpsEnabled: c.followUpsEnabled,
      hintsEnabled: c.hintsEnabled,
      timerEnabled: c.timerEnabled,
      readAloudEnabled: c.readAloudEnabled,
    );
  }
}

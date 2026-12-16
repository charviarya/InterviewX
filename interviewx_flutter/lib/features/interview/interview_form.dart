import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/interview_options.dart';
import '../../core/constants/labels.dart';

/// All values on the Start Interview page, with the validation rules in one
/// place so they can be tested without any widgets.
class InterviewForm {
  final String roleChoice; // one of [jobRoles] or [customRoleLabel]
  final String customRole;
  final ExperienceLevel experience;
  final InterviewType type;
  final Difficulty difficulty;
  final int duration;
  final int? questionPreset; // null means "custom"
  final String customCount;
  final AnswerMode answerMode;
  final Set<String> subjects;
  final String jobDescription;
  final int? resumeId;
  final bool useAi;
  final bool followUps;
  final bool hints;
  final bool timer;
  final bool readAloud;

  const InterviewForm({
    this.roleChoice = 'Software Developer',
    this.customRole = '',
    this.experience = ExperienceLevel.fresher,
    this.type = InterviewType.technical,
    this.difficulty = Difficulty.intermediate,
    this.duration = 20,
    this.questionPreset = 5,
    this.customCount = '',
    this.answerMode = AnswerMode.text,
    this.subjects = const {},
    this.jobDescription = '',
    this.resumeId,
    this.useAi = true,
    this.followUps = false,
    this.hints = true,
    this.timer = true,
    this.readAloud = false,
  });

  /// Starting values taken from the user's profile and saved preferences.
  factory InterviewForm.fromProfile(MyProfile me) {
    final role = me.profile.targetRole;
    final isListed = role != null && jobRoles.contains(role);
    return InterviewForm(
      roleChoice: isListed
          ? role
          : (role != null && role.isNotEmpty ? customRoleLabel : jobRoles.first),
      customRole: isListed ? '' : (role ?? ''),
      experience: me.profile.experienceLevel ?? ExperienceLevel.fresher,
      duration: interviewDurations.contains(me.settings.defaultDurationMinutes)
          ? me.settings.defaultDurationMinutes
          : 20,
    );
  }

  InterviewForm copyWith({
    String? roleChoice,
    String? customRole,
    ExperienceLevel? experience,
    InterviewType? type,
    Difficulty? difficulty,
    int? duration,
    Object? questionPreset = _keep,
    String? customCount,
    AnswerMode? answerMode,
    Set<String>? subjects,
    String? jobDescription,
    Object? resumeId = _keep,
    bool? useAi,
    bool? followUps,
    bool? hints,
    bool? timer,
    bool? readAloud,
  }) =>
      InterviewForm(
        roleChoice: roleChoice ?? this.roleChoice,
        customRole: customRole ?? this.customRole,
        experience: experience ?? this.experience,
        type: type ?? this.type,
        difficulty: difficulty ?? this.difficulty,
        duration: duration ?? this.duration,
        questionPreset:
            identical(questionPreset, _keep) ? this.questionPreset : questionPreset as int?,
        customCount: customCount ?? this.customCount,
        answerMode: answerMode ?? this.answerMode,
        subjects: subjects ?? this.subjects,
        jobDescription: jobDescription ?? this.jobDescription,
        resumeId: identical(resumeId, _keep) ? this.resumeId : resumeId as int?,
        useAi: useAi ?? this.useAi,
        followUps: followUps ?? this.followUps,
        hints: hints ?? this.hints,
        timer: timer ?? this.timer,
        readAloud: readAloud ?? this.readAloud,
      );

  static const _keep = Object();

  String get jobRole =>
      (roleChoice == customRoleLabel ? customRole : roleChoice).trim();

  /// The chosen number of questions, or null while a custom value is invalid.
  int? get questionCount =>
      questionPreset ?? int.tryParse(customCount.trim());

  /// The first problem with the form, or null when it is ready to start.
  String? validate() {
    if (jobRole.isEmpty) return 'Enter the job role you are preparing for.';
    if (jobRole.length > 80) return 'The job role must be at most 80 characters.';

    final count = questionCount;
    if (count == null) return 'Enter how many questions you want.';
    if (count < 1 || count > maxQuestionCount) {
      return 'The number of questions must be between 1 and $maxQuestionCount.';
    }
    final limit = maxQuestionsForDuration(duration);
    if (count > limit) {
      return '$count questions is too many for $duration minutes. '
          'Choose at most $limit or a longer duration.';
    }
    if (jobDescription.length > maxJobDescriptionLength) {
      return 'The job description must be at most $maxJobDescriptionLength characters.';
    }
    return null;
  }

  /// [aiAvailable] must come from the server's AI status: the request never
  /// asks for AI features the server has said it cannot provide.
  InterviewConfig toConfig({bool aiAvailable = false}) => InterviewConfig(
        jobRole: jobRole,
        experienceLevel: experience,
        interviewType: type,
        difficulty: difficulty,
        durationMinutes: duration,
        questionCount: questionCount ?? 0,
        answerMode: answerMode,
        subjects: interviewTypeUsesSubjects(type) ? subjects.toList() : const [],
        jobDescription: jobDescription.trim().isEmpty ? null : jobDescription.trim(),
        resumeId: resumeId,
        useAi: useAi && aiAvailable,
        followUpsEnabled: followUps && aiAvailable,
        hintsEnabled: hints,
        timerEnabled: timer,
        readAloudEnabled: readAloud,
      );

  /// One-line description for the summary card.
  String get summary {
    final count = questionCount;
    return '${type.label} · ${difficulty.label} · $duration min · '
        '${count == null ? '?' : '$count'} questions · ${answerMode.label} answers';
  }
}

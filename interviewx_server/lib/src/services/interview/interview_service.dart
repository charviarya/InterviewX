import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../common/activity_logger.dart';
import '../common/app_errors.dart';
import '../common/validators.dart';
import '../ai/ai_service.dart';
import '../notifications/notification_service.dart';
import '../ai/follow_up_generator.dart';
import '../ai/question_generator.dart';
import 'interview_validator.dart';
import '../resume/jd_analyzer.dart';
import '../resume/resume_analyzer.dart';
import '../resume/resume_parser.dart';
import '../resume/skill_catalog.dart';
import 'question_selector.dart';

/// Interview lifecycle: create, answer, skip, pause, resume and end.
///
/// Every public method takes the authenticated [userId] and only ever reads or
/// writes rows that belong to that user. An interview that does not exist and
/// one that belongs to someone else look identical to the caller (not found).
class InterviewService {
  static const maxUnfinished = 5;
  static const maxPerDay = 30;
  static const maxAnswerLength = 10000;
  static const _clockSlackSeconds = 5;
  static const _maxQuestionSeconds = 3600;

  /// Time since the last save that a reload still counts as practice. The app
  /// saves every 30 s while open, so this only covers a refresh or a short
  /// connection loss; a tab left closed for hours is not counted as practice.
  static const _maxUnsavedSeconds = 90;

  // ------------------------------------------------------------- create

  static Future<InterviewView> create(
      Session session, UuidValue userId, InterviewConfig input) async {
    final config = InterviewValidator.validate(input);

    final unfinished = await InterviewSession.db.count(
      session,
      where: (t) =>
          t.authUserId.equals(userId) &
          (t.status.equals(SessionStatus.inProgress) |
              t.status.equals(SessionStatus.paused)),
    );
    if (unfinished >= maxUnfinished) {
      throw Errors.validation(
          'You have $unfinished unfinished interviews. Finish or end one before starting another.');
    }
    final today = await InterviewSession.db.count(
      session,
      where: (t) =>
          t.authUserId.equals(userId) &
          (t.createdAt > DateTime.now().toUtc().subtract(const Duration(days: 1))),
    );
    if (today >= maxPerDay) {
      throw Errors.rateLimited(
          'You have started $maxPerDay interviews in the last 24 hours. Please try again later.');
    }

    final aiReady = await AiService.availableFor(session, userId);
    if (config.followUpsEnabled && !aiReady) {
      throw Errors.validation(
          'Follow-up questions need an AI provider, which is not set up on this server.');
    }
    final tailoring = await _tailoring(session, userId, config);
    final plan = await _planQuestions(session, userId, config,
        aiReady: aiReady, tailoring: tailoring);
    final questions = plan.questions;
    if (questions.isEmpty) {
      throw Errors.validation(
          'No questions are available for this selection yet. Try another type or subject.');
    }

    final created = await session.db.transaction((tx) async {
      final interview = await InterviewSession.db.insertRow(
        session,
        InterviewSession(
          authUserId: userId,
          title: _title(config),
          jobRole: config.jobRole,
          experienceLevel: config.experienceLevel,
          interviewType: config.interviewType,
          difficulty: config.difficulty,
          durationMinutes: config.durationMinutes,
          plannedQuestionCount: questions.length,
          answerMode: config.answerMode,
          subjects: config.subjects,
          jobDescription: config.jobDescription,
          resumeId: tailoring?.resumeId,
          followUpsEnabled: config.followUpsEnabled,
          hintsEnabled: config.hintsEnabled,
          timerEnabled: config.timerEnabled,
          readAloudEnabled: config.readAloudEnabled,
          questionSource: questions.any((q) => q.source == ContentSource.ai)
              ? ContentSource.ai
              : questions.any((q) => q.source == ContentSource.computed)
                  ? ContentSource.computed
                  : ContentSource.questionBank,
        ),
        transaction: tx,
      );
      await InterviewQuestion.db.insert(
        session,
        [
          for (var i = 0; i < questions.length; i++)
            InterviewQuestion(
              authUserId: userId,
              interviewId: interview.id!,
              orderIndex: i,
              text: questions[i].text,
              category: questions[i].category,
              topic: questions[i].topic,
              hint: questions[i].hint,
              bankQuestionId: questions[i].bankQuestionId,
              source: questions[i].source,
            ),
        ],
        transaction: tx,
      );
      return interview;
    });

    await ActivityLogger.log(session,
        action: 'interview_created',
        userId: userId,
        entityType: 'interview',
        entityId: created.id);

    final shortfall = questions.length < config.questionCount
        ? 'Only ${questions.length} questions matched your selection, so this interview has ${questions.length}.'
        : null;
    final notice = [plan.notice, shortfall].whereType<String>().join(' ');
    return _view(session, userId, created,
        notice: notice.isEmpty ? null : notice);
  }

  // --------------------------------------------------------------- read

  static Future<InterviewView> get(
      Session session, UuidValue userId, int interviewId) async {
    return _view(session, userId,
        _withLiveClock(await _load(session, userId, interviewId)));
  }

  /// The user's most recently touched unfinished interview, if any.
  static Future<InterviewView?> active(Session session, UuidValue userId) async {
    final rows = await InterviewSession.db.find(
      session,
      where: (t) =>
          t.authUserId.equals(userId) &
          (t.status.equals(SessionStatus.inProgress) |
              t.status.equals(SessionStatus.paused)),
      orderByList: (t) => [t.updatedAt.desc()],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return _view(session, userId, _withLiveClock(rows.first));
  }

  // ------------------------------------------------------------ answers

  static Future<InterviewView> submitAnswer(
    Session session,
    UuidValue userId, {
    required int interviewId,
    required int questionId,
    required String text,
    required AnswerInputMode inputMode,
    required int timeSpentSeconds,
    required int elapsedSeconds,
  }) async {
    final answer = text.trim();
    if (answer.isEmpty) {
      throw Errors.validation('Please write an answer before submitting.');
    }
    if (answer.length > maxAnswerLength) {
      throw Errors.validation(
          'Answers can be at most $maxAnswerLength characters.');
    }
    return _record(session, userId,
        interviewId: interviewId,
        questionId: questionId,
        text: answer,
        skipped: false,
        inputMode: inputMode,
        timeSpentSeconds: timeSpentSeconds,
        elapsedSeconds: elapsedSeconds);
  }

  static Future<InterviewView> skipQuestion(
    Session session,
    UuidValue userId, {
    required int interviewId,
    required int questionId,
    required int timeSpentSeconds,
    required int elapsedSeconds,
  }) {
    return _record(session, userId,
        interviewId: interviewId,
        questionId: questionId,
        text: '',
        skipped: true,
        inputMode: AnswerInputMode.text,
        timeSpentSeconds: timeSpentSeconds,
        elapsedSeconds: elapsedSeconds);
  }

  static Future<InterviewView> _record(
    Session session,
    UuidValue userId, {
    required int interviewId,
    required int questionId,
    required String text,
    required bool skipped,
    required AnswerInputMode inputMode,
    required int timeSpentSeconds,
    required int elapsedSeconds,
  }) async {
    var interview = await _load(session, userId, interviewId);

    final question = await InterviewQuestion.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(questionId) &
          t.interviewId.equals(interviewId) &
          t.authUserId.equals(userId),
    );
    if (question == null) throw Errors.notFound('Question');

    // Re-sending an answer (for example after a dropped connection) is safe:
    // the first stored answer wins and the current state is returned.
    final existing = await _answerFor(session, userId, questionId);
    if (existing != null) return _view(session, userId, interview);

    if (interview.status == SessionStatus.paused) {
      throw Errors.conflict('This interview is paused. Resume it to continue.');
    }
    if (interview.status != SessionStatus.inProgress) {
      throw Errors.conflict('This interview has already ended.');
    }
    if (!skipped &&
        inputMode == AnswerInputMode.voice &&
        interview.answerMode == AnswerMode.text) {
      throw Errors.validation('This interview accepts text answers only.');
    }

    final elapsed = _clampElapsed(interview, elapsedSeconds);

    // The model is asked before anything is written, so the answer and its
    // follow-up are saved together or not at all. If the model is slow or
    // unavailable the interview simply continues with the next question.
    GeneratedFollowUp? followUp;
    String? notice;
    if (!skipped && await _wantsFollowUp(session, userId, interview, question, elapsed)) {
      try {
        followUp = await AiFollowUpGenerator.generate(session, userId,
            interview: interview, question: question, answer: text);
      } on AppException catch (e) {
        notice = 'A follow-up question could not be generated (${e.message}) '
            'so the interview continues with the next question.';
      }
    }

    final pendingFollowUp = followUp;
    try {
      interview = await session.db.transaction((tx) async {
        await InterviewAnswer.db.insertRow(
          session,
          InterviewAnswer(
            authUserId: userId,
            interviewId: interviewId,
            questionId: questionId,
            text: text,
            inputMode: inputMode,
            skipped: skipped,
            timeSpentSeconds: timeSpentSeconds.clamp(0, _maxQuestionSeconds),
          ),
          transaction: tx,
        );
        if (pendingFollowUp != null) {
          // Make room right after the question it follows.
          final later = await InterviewQuestion.db.find(
            session,
            where: (t) =>
                t.interviewId.equals(interviewId) &
                (t.orderIndex > question.orderIndex),
            transaction: tx,
          );
          for (final q in later) {
            await InterviewQuestion.db.updateRow(
              session,
              q.copyWith(orderIndex: q.orderIndex + 1),
              transaction: tx,
            );
          }
          await InterviewQuestion.db.insertRow(
            session,
            InterviewQuestion(
              authUserId: userId,
              interviewId: interviewId,
              orderIndex: question.orderIndex + 1,
              text: pendingFollowUp.text,
              category: question.category,
              topic: pendingFollowUp.topic ?? question.topic,
              isFollowUp: true,
              parentQuestionId: question.id,
              source: ContentSource.ai,
            ),
            transaction: tx,
          );
        }
        final answered = await InterviewAnswer.db.count(
          session,
          where: (t) => t.interviewId.equals(interviewId),
          transaction: tx,
        );
        final total = await InterviewQuestion.db.count(
          session,
          where: (t) => t.interviewId.equals(interviewId),
          transaction: tx,
        );
        final done = answered >= total;
        return InterviewSession.db.updateRow(
          session,
          interview.copyWith(
            elapsedSeconds: elapsed,
            status: done ? SessionStatus.completed : SessionStatus.inProgress,
            completedAt: done ? DateTime.now().toUtc() : null,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      });
    } catch (e) {
      // A concurrent request may have stored the same answer first.
      if (await _answerFor(session, userId, questionId) != null) {
        return _view(session, userId, await _load(session, userId, interviewId));
      }
      rethrow;
    }

    if (interview.status == SessionStatus.completed) {
      await ActivityLogger.log(session,
          action: 'interview_completed',
          userId: userId,
          entityType: 'interview',
          entityId: interviewId);
      await NotificationService.interviewCompleted(session, userId, interview);
    }
    return _view(session, userId, interview, notice: notice);
  }

  // ------------------------------------------------------ state changes

  static Future<InterviewView> saveProgress(Session session, UuidValue userId,
      int interviewId, int elapsedSeconds) async {
    final interview = await _load(session, userId, interviewId);
    if (interview.status != SessionStatus.inProgress) {
      return _view(session, userId, interview);
    }
    final saved = await InterviewSession.db.updateRow(
      session,
      interview.copyWith(
        elapsedSeconds: _clampElapsed(interview, elapsedSeconds),
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    return _view(session, userId, saved);
  }

  static Future<InterviewView> pause(Session session, UuidValue userId,
      int interviewId, int elapsedSeconds) async {
    final interview = await _load(session, userId, interviewId);
    if (interview.status == SessionStatus.paused) {
      return _view(session, userId, interview);
    }
    if (interview.status != SessionStatus.inProgress) {
      throw Errors.conflict('This interview has already ended.');
    }
    final saved = await InterviewSession.db.updateRow(
      session,
      interview.copyWith(
        status: SessionStatus.paused,
        elapsedSeconds: _clampElapsed(interview, elapsedSeconds),
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    return _view(session, userId, saved);
  }

  static Future<InterviewView> resume(
      Session session, UuidValue userId, int interviewId) async {
    final interview = await _load(session, userId, interviewId);
    if (interview.status == SessionStatus.inProgress) {
      return _view(session, userId, interview);
    }
    if (interview.status != SessionStatus.paused) {
      throw Errors.conflict('This interview has already ended.');
    }
    // updatedAt restarts the clock so time spent paused is never counted.
    final saved = await InterviewSession.db.updateRow(
      session,
      interview.copyWith(
        status: SessionStatus.inProgress,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    return _view(session, userId, saved);
  }

  /// Ends an unfinished interview early. Answers already given are kept.
  static Future<InterviewView> end(Session session, UuidValue userId,
      int interviewId, int elapsedSeconds) async {
    final interview = await _load(session, userId, interviewId);
    if (interview.status == SessionStatus.completed ||
        interview.status == SessionStatus.abandoned) {
      return _view(session, userId, interview);
    }
    final saved = await InterviewSession.db.updateRow(
      session,
      interview.copyWith(
        status: SessionStatus.abandoned,
        elapsedSeconds: interview.status == SessionStatus.inProgress
            ? _clampElapsed(interview, elapsedSeconds)
            : interview.elapsedSeconds,
        completedAt: DateTime.now().toUtc(),
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    await ActivityLogger.log(session,
        action: 'interview_ended_early',
        userId: userId,
        entityType: 'interview',
        entityId: interviewId);
    return _view(session, userId, saved);
  }

  // -------------------------------------------------- question planning

  /// Writes the question list: AI-written when the user asked for it and a
  /// provider is set up, otherwise from the built-in bank. Anything that comes
  /// from the bank is labelled as such on the question itself, and a failure
  /// of the AI is reported in [_Plan.notice] rather than hidden.
  static Future<_Plan> _planQuestions(
    Session session,
    UuidValue userId,
    InterviewConfig config, {
    required bool aiReady,
    _Tailoring? tailoring,
  }) async {
    Future<List<_Planned>> fromBank(InterviewConfig c) async => [
          for (final q in await QuestionSelector.select(session, userId, c))
            _Planned(
              text: q.text,
              category: q.category,
              topic: q.topic,
              hint: q.hint,
              bankQuestionId: q.id,
              source: ContentSource.questionBank,
            ),
        ];

    /// Questions built by rules from the resume and job description, mixed
    /// with bank questions. Used whenever the AI is not asking.
    Future<_Plan> calculated(String? why) async {
      final tailored = tailoring?.questionsFor(config) ?? const <_Planned>[];
      if (tailored.isEmpty) {
        return _Plan(await fromBank(config), notice: why);
      }
      final share = min(tailored.length, (config.questionCount * 0.6).ceil());
      final bank = (await fromBank(config.copyWith(
              questionCount: max(1, config.questionCount - share))))
          .take(config.questionCount - share)
          .toList();
      final picked = tailored.take(share).toList();
      final mixed = <_Planned>[];
      for (var i = 0; i < max(picked.length, bank.length); i++) {
        if (i < picked.length) mixed.add(picked[i]);
        if (i < bank.length) mixed.add(bank[i]);
      }
      final what = tailoring!.describe();
      return _Plan(mixed.take(config.questionCount).toList(),
          notice: [
            ?why,
            '${picked.length} question${picked.length == 1 ? ' is' : 's are'} '
                'built from $what by the app using fixed templates, not by an AI. '
                'They are labelled "Calculated".',
          ].join(' '));
    }

    if (!config.useAi) return calculated(null);
    if (!aiReady) {
      return calculated('AI is not available (not set up on this server, or '
          'turned off in your Settings), so this interview uses the built-in '
          'question bank.');
    }

    try {
      final written = await AiQuestionGenerator.generate(
        session,
        userId,
        config,
        count: config.questionCount,
        avoid: await _recentQuestionTexts(session, userId),
        resumeContext: tailoring?.resumeContext(),
      );
      final ai = [
        for (final q in written)
          _Planned(
            text: q.text,
            category: q.category,
            topic: q.topic,
            hint: q.hint,
            source: ContentSource.ai,
          ),
      ];
      final missing = config.questionCount - ai.length;
      if (missing <= 0) return _Plan(ai);
      final extra = (await fromBank(config.copyWith(questionCount: missing)))
          .take(missing)
          .toList();
      return _Plan([...ai, ...extra],
          notice: 'The AI wrote ${ai.length} of ${config.questionCount} questions. '
              '${extra.length} come from the built-in question bank and are labelled.');
    } on AppException catch (e) {
      return calculated('AI could not write questions (${e.message}) so this '
          'interview uses the built-in question bank.');
    }
  }

  /// The user's resume and job description for this interview, or null when
  /// neither was given. A resume that is not the user's is reported as missing.
  static Future<_Tailoring?> _tailoring(
      Session session, UuidValue userId, InterviewConfig config) async {
    final jd = config.jobDescription?.trim();
    final hasJd = jd != null && jd.isNotEmpty;
    if (config.resumeId == null && !hasJd) return null;

    ResumeRecord? resume;
    ResumeAnalysis? analysis;
    if (config.resumeId != null) {
      resume = await ResumeRecord.db.findFirstRow(
        session,
        where: (t) =>
            t.id.equals(config.resumeId!) & t.authUserId.equals(userId),
      );
      if (resume == null) throw Errors.notFound('Resume');
      analysis = await ResumeAnalysis.db.findFirstRow(
        session,
        where: (t) =>
            t.authUserId.equals(userId) & t.resumeId.equals(resume!.id!),
      );
    }
    return _Tailoring(
      resumeId: resume?.id,
      analysis: analysis,
      jobDescription: hasJd ? jd : null,
    );
  }

  /// Text of the questions from the user's last few interviews, so the model
  /// is told not to repeat them.
  static Future<List<String>> _recentQuestionTexts(
      Session session, UuidValue userId) async {
    final sessions = await InterviewSession.db.find(
      session,
      where: (t) => t.authUserId.equals(userId),
      orderByList: (t) => [t.createdAt.desc()],
      limit: 3,
    );
    if (sessions.isEmpty) return const [];
    final ids = sessions.map((e) => e.id!).toSet();
    final rows = await InterviewQuestion.db.find(
      session,
      where: (t) => t.authUserId.equals(userId) & t.interviewId.inSet(ids),
      orderByList: (t) => [t.createdAt.desc()],
      limit: 20,
    );
    return [for (final q in rows) if (!q.isFollowUp) q.text];
  }

  /// At most one follow-up per question, never a follow-up to a follow-up, and
  /// at most a third of the planned question count in total. Not once the time
  /// the user chose has run out.
  static int maxFollowUps(int plannedQuestionCount) =>
      max(1, (plannedQuestionCount / 3).ceil());

  static Future<bool> _wantsFollowUp(
    Session session,
    UuidValue userId,
    InterviewSession interview,
    InterviewQuestion question,
    int elapsedSeconds,
  ) async {
    if (!interview.followUpsEnabled || question.isFollowUp) return false;
    if (interview.timerEnabled &&
        elapsedSeconds >= interview.durationMinutes * 60) {
      return false;
    }
    if (!await AiService.availableFor(session, userId)) return false;
    final soFar = await InterviewQuestion.db.count(
      session,
      where: (t) =>
          t.interviewId.equals(interview.id!) &
          t.authUserId.equals(userId) &
          t.isFollowUp.equals(true),
    );
    return soFar < maxFollowUps(interview.plannedQuestionCount);
  }

  // ------------------------------------------------------------ helpers

  static Future<InterviewSession> _load(
      Session session, UuidValue userId, int interviewId) async {
    final row = await InterviewSession.db.findFirstRow(
      session,
      where: (t) => t.id.equals(interviewId) & t.authUserId.equals(userId),
    );
    if (row == null) throw Errors.notFound('Interview');
    return row;
  }

  static Future<InterviewAnswer?> _answerFor(
          Session session, UuidValue userId, int questionId) =>
      InterviewAnswer.db.findFirstRow(
        session,
        where: (t) =>
            t.questionId.equals(questionId) & t.authUserId.equals(userId),
      );

  /// An interview that is running keeps counting between saves. A reload shows
  /// those seconds (up to [_maxUnsavedSeconds]) instead of losing them.
  static InterviewSession _withLiveClock(InterviewSession interview) {
    if (interview.status != SessionStatus.inProgress) return interview;
    final gap =
        DateTime.now().toUtc().difference(interview.updatedAt.toUtc()).inSeconds;
    final extra = min<int>(max<int>(0, gap), _maxUnsavedSeconds);
    return interview.copyWith(elapsedSeconds: interview.elapsedSeconds + extra);
  }

  /// Accepts the client's elapsed time but never lets it run faster than the
  /// server clock (plus a small slack), so practice hours cannot be inflated.
  static int _clampElapsed(InterviewSession interview, int claimed) {
    final sinceLastSave =
        DateTime.now().toUtc().difference(interview.updatedAt.toUtc()).inSeconds;
    final int ceiling = interview.elapsedSeconds +
        max<int>(0, sinceLastSave) +
        _clockSlackSeconds;
    final int floor = max<int>(claimed, interview.elapsedSeconds);
    return min<int>(floor, ceiling);
  }

  static String _title(InterviewConfig c) {
    final type = switch (c.interviewType) {
      InterviewType.hr => 'HR',
      InterviewType.technical => 'Technical',
      InterviewType.coding => 'Coding',
      InterviewType.behavioral => 'Behavioral',
      InterviewType.mixed => 'Mixed',
    };
    return '$type interview - ${Validators.requiredText(c.jobRole, 'Job role', max: 80)}';
  }

  static Future<InterviewView> _view(
    Session session,
    UuidValue userId,
    InterviewSession interview, {
    String? notice,
  }) async {
    final questions = await InterviewQuestion.db.find(
      session,
      where: (t) =>
          t.interviewId.equals(interview.id!) & t.authUserId.equals(userId),
      orderByList: (t) => [t.orderIndex.asc()],
    );
    final answers = await InterviewAnswer.db.find(
      session,
      where: (t) =>
          t.interviewId.equals(interview.id!) & t.authUserId.equals(userId),
    );
    final answeredIds = answers.map((a) => a.questionId).toSet();
    final current = interview.status == SessionStatus.inProgress ||
            interview.status == SessionStatus.paused
        ? questions.where((q) => !answeredIds.contains(q.id)).firstOrNull
        : null;

    return InterviewView(
      session: interview,
      // Hints only travel to the client when the user turned them on.
      questions: [
        for (final q in questions)
          interview.hintsEnabled ? q : q.copyWith(hint: null),
      ],
      answers: answers,
      currentQuestionId: current?.id,
      notice: notice,
    );
  }
}

class _Planned {
  final String text;
  final QuestionCategory category;
  final String? topic;
  final String? hint;
  final int? bankQuestionId;
  final ContentSource source;
  const _Planned({
    required this.text,
    required this.category,
    this.topic,
    this.hint,
    this.bankQuestionId,
    required this.source,
  });
}

class _Plan {
  final List<_Planned> questions;
  final String? notice;
  const _Plan(this.questions, {this.notice});
}

/// What an interview is tailored to: a resume's analysis and/or a pasted job
/// description. Holds only extracted facts, never the resume text.
class _Tailoring {
  final int? resumeId;
  final ResumeAnalysis? analysis;
  final String? jobDescription;
  const _Tailoring({this.resumeId, this.analysis, this.jobDescription});

  String describe() => [
        if (analysis != null) 'your resume',
        if (jobDescription != null) 'the job description',
      ].join(' and ');

  bool _fits(InterviewType type, QuestionCategory c) {
    switch (type) {
      case InterviewType.hr:
        return c == QuestionCategory.hr || c == QuestionCategory.behavioral;
      case InterviewType.behavioral:
        return c == QuestionCategory.behavioral;
      case InterviewType.technical:
      case InterviewType.coding:
        return c == QuestionCategory.technical;
      case InterviewType.mixed:
        return true;
    }
  }

  List<_Planned> questionsFor(InterviewConfig config) {
    final out = <TemplateQuestion>[];
    final a = analysis;
    if (a != null) {
      final parsed = ParsedResume(
        skills: a.skills,
        education: a.education,
        projects: a.projects,
        experience: a.experience,
        certifications: a.certifications,
        sections: const {},
        wordCount: 0,
        bulletCount: 0,
        quantifiedBullets: 0,
      );
      final profile = profileForRole(config.jobRole);
      final fit = profile == null ? null : ResumeAnalyzer.fit(a.skills, profile);
      out.addAll(ResumeQuestionBuilder.build(parsed, fit));
    }
    final jd = jobDescription;
    if (jd != null) {
      final analysed = JobDescriptionAnalyzer.analyze(jd,
          targetRole: config.jobRole, resumeSkills: analysis?.skills);
      out.addAll(JobDescriptionAnalyzer.questions(analysed));
    }
    // Alternate between resume and job-description questions, drop repeats.
    final seen = <String>{};
    return [
      for (final q in out)
        if (_fits(config.interviewType, q.category) && seen.add(q.text))
          _Planned(
            text: q.text,
            category: q.category,
            topic: q.topic,
            source: ContentSource.computed,
          ),
    ];
  }

  /// Facts from the resume for the AI prompt: no contact details, no raw text.
  String? resumeContext() {
    final a = analysis;
    if (a == null) return null;
    String line(String label, List<String> items, int max) => items.isEmpty
        ? ''
        : '$label: ${items.take(max).join('; ')}\n';
    return (line('Skills', a.skills, 25) +
            line('Projects', a.projects, 5) +
            line('Experience', a.experience, 5) +
            line('Education', a.education, 3) +
            line('Certifications', a.certifications, 5))
        .trim();
  }
}

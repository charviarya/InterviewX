import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// Picks questions from the built-in bank for an interview configuration.
class QuestionSelector {
  static const _recentSessions = 3;
  static const _maxCandidates = 1000;

  static Future<List<QuestionBank>> select(
    Session session,
    UuidValue userId,
    InterviewConfig config, {
    Random? random,
  }) async {
    final rng = random ?? Random();
    final all = await QuestionBank.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      limit: _maxCandidates,
    );
    final recent = await _recentlyUsed(session, userId);

    List<QuestionBank> pool(bool Function(QuestionBank) test) {
      final matches = all.where(test).toList();
      final fresh = matches.where((q) => !recent.contains(q.id)).toList();
      // Fall back to repeats only when there are not enough unseen questions.
      return _ranked(fresh, config.difficulty, rng) +
          _ranked(matches.where((q) => recent.contains(q.id)).toList(),
              config.difficulty, rng);
    }

    bool subjectOk(QuestionBank q) =>
        config.subjects.isEmpty || config.subjects.contains(q.subject);
    final people = pool((q) =>
        q.category == QuestionCategory.hr ||
        q.category == QuestionCategory.behavioral);
    final hrOnly = pool((q) => q.category == QuestionCategory.hr);
    final behavioral = pool((q) => q.category == QuestionCategory.behavioral);
    final technical =
        pool((q) => q.category == QuestionCategory.technical && subjectOk(q));
    // Coding interviews also draw on algorithm theory; mixed interviews take
    // their coding share from real coding questions only.
    final codingOnly = pool((q) => q.category == QuestionCategory.coding);
    final coding = pool((q) =>
        q.category == QuestionCategory.coding ||
        (q.category == QuestionCategory.technical &&
            q.subject == 'Data Structures and Algorithms'));

    final n = config.questionCount;
    final picked = <QuestionBank>[];
    void take(List<QuestionBank> from, int count) {
      for (final q in from) {
        if (count <= 0) break;
        if (picked.any((p) => p.id == q.id)) continue;
        picked.add(q);
        count--;
      }
    }

    switch (config.interviewType) {
      case InterviewType.hr:
        take(hrOnly, n);
        take(behavioral, n - picked.length);
      case InterviewType.behavioral:
        take(behavioral, n);
        take(hrOnly, n - picked.length);
      case InterviewType.technical:
        take(technical, n);
      case InterviewType.coding:
        take(coding, n);
      case InterviewType.mixed:
        final peopleShare = max(1, (n * 0.3).round());
        final codingShare = n >= 5 ? max(1, (n * 0.2).round()) : 0;
        take(people, peopleShare);
        take(codingOnly, codingShare);
        take(technical, n - picked.length);
        // Top up from any pool if one ran short.
        take(people, n - picked.length);
        take(codingOnly, n - picked.length);
    }

    return _conversationOrder(picked.take(n).toList());
  }

  /// Questions the user was asked in their latest few interviews.
  static Future<Set<int?>> _recentlyUsed(Session session, UuidValue userId) async {
    final sessions = await InterviewSession.db.find(
      session,
      where: (t) => t.authUserId.equals(userId),
      orderByList: (t) => [t.createdAt.desc()],
      limit: _recentSessions,
    );
    if (sessions.isEmpty) return {};
    final ids = sessions.map((s) => s.id!).toSet();
    final questions = await InterviewQuestion.db.find(
      session,
      where: (t) => t.authUserId.equals(userId) & t.interviewId.inSet(ids),
    );
    return questions.map((q) => q.bankQuestionId).toSet();
  }

  /// Shuffles, then orders by how close each question is to the target
  /// difficulty (exact matches first, then neighbours).
  static List<QuestionBank> _ranked(
      List<QuestionBank> list, Difficulty target, Random rng) {
    final shuffled = [...list]..shuffle(rng);
    int distance(QuestionBank q) => (q.difficulty.index - target.index).abs();
    shuffled.sort((a, b) => distance(a).compareTo(distance(b)));
    return shuffled;
  }

  /// A natural interview order: introductions first, then people questions,
  /// technical ones, and coding last; easier before harder within each group.
  static List<QuestionBank> _conversationOrder(List<QuestionBank> list) {
    int group(QuestionBank q) {
      if (q.topic == 'Introduction') return 0;
      return switch (q.category) {
        QuestionCategory.hr || QuestionCategory.behavioral => 1,
        QuestionCategory.technical || QuestionCategory.aptitude => 2,
        QuestionCategory.coding => 3,
      };
    }

    final indexed = list.asMap().entries.toList();
    indexed.sort((a, b) {
      final g = group(a.value).compareTo(group(b.value));
      if (g != 0) return g;
      final d = a.value.difficulty.index.compareTo(b.value.difficulty.index);
      return d != 0 ? d : a.key.compareTo(b.key);
    });
    return [for (final e in indexed) e.value];
  }
}

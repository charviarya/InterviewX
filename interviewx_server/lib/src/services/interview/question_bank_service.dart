import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import 'question_bank_seed.dart';

/// Loads the built-in questions into an empty question bank. It never touches
/// a bank that already has rows, so admin edits and deletions are respected.
class QuestionBankService {
  static Future<int> seedIfEmpty(Session session) async {
    final existing = await QuestionBank.db.count(session);
    if (existing > 0) return 0;
    final rows = [
      for (final q in seedQuestions)
        QuestionBank(
          category: q.category,
          subject: q.subject,
          topic: q.topic,
          difficulty: q.difficulty,
          text: q.text,
          hint: q.hint,
          sampleAnswer: q.sampleAnswer,
          tags: [q.subject, q.topic],
        ),
    ];
    await QuestionBank.db.insert(session, rows);
    session.log('Seeded ${rows.length} built-in questions.');
    return rows.length;
  }
}

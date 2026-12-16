import 'package:interviewx_client/interviewx_client.dart';

import '../constants/interview_options.dart';
import '../constants/labels.dart';

/// Quotes a CSV field (RFC 4180) and neutralises spreadsheet formulas.
///
/// Answers are typed by the user and feedback comes from a model, so a cell
/// could start with `=`, `+`, `-` or `@` and be run as a formula when opened in
/// a spreadsheet. A leading apostrophe makes the spreadsheet treat it as text.
String csvCell(Object? value) {
  var text = value?.toString() ?? '';
  if (text.isNotEmpty && '=+-@\t\r'.contains(text[0])) text = "'$text";
  if (text.contains(RegExp(r'[",\r\n]'))) {
    text = '"${text.replaceAll('"', '""')}"';
  }
  return text;
}

String _row(Iterable<Object?> cells) => cells.map(csvCell).join(',');

String _num(num? v) => v == null ? '' : (v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1));

/// One row per question with the scores and feedback, plus an overall row, as
/// a CSV file's text. Skipped and unscored questions are included with empty
/// score cells so the file matches the interview.
String buildReportCsv(ReportView view) {
  final s = view.session;
  final report = view.report;
  final out = StringBuffer();

  // A short header block, then a blank line, then the table.
  out
    ..writeln(_row(['InterviewX report']))
    ..writeln(_row(['Interview', s.title]))
    ..writeln(_row(['Job role', s.jobRole]))
    ..writeln(_row(['Type', s.interviewType.label]))
    ..writeln(_row(['Difficulty', s.difficulty.label]))
    ..writeln(_row(['Experience level', s.experienceLevel.label]))
    ..writeln(_row(['Status', s.status.label]))
    ..writeln(_row(['Date', (s.completedAt ?? s.startedAt).toUtc().toIso8601String()]))
    ..writeln(_row(['Time used (seconds)', s.elapsedSeconds]));
  if (report != null) {
    out
      ..writeln(_row(['Overall score', _num(report.overallScore)]))
      ..writeln(_row(['Technical score', _num(report.technicalScore)]))
      ..writeln(_row(['HR and behavioral score', _num(report.hrScore)]))
      ..writeln(_row(['Communication score', _num(report.communicationScore)]))
      ..writeln(_row([
        'Summary source',
        report.source == ContentSource.ai
            ? 'AI${report.model == null ? '' : ' (${report.model})'}'
            : 'Calculated from scores'
      ]));
  }
  out.writeln();

  out.writeln(_row([
    'No.',
    'Category',
    'Topic',
    'Follow-up',
    'Question',
    'Status',
    'Answer',
    'Overall',
    'Relevance',
    'Technical accuracy',
    'Completeness',
    'Clarity',
    'Communication',
    'Problem solving',
    'Basis for scores',
    'Feedback',
    'Missing concepts',
    'Mistakes',
    'Suggestions',
    'Improved answer',
    'Topics to study',
    'STAR situation',
    'STAR task',
    'STAR action',
    'STAR result',
  ]));

  String star(int? v) => v == null ? '' : const ['Missing', 'Partly', 'Clear'][v.clamp(0, 2)];

  for (var i = 0; i < view.items.length; i++) {
    final item = view.items[i];
    final q = item.question;
    final a = item.answer;
    final e = item.evaluation;
    final status = a == null
        ? 'Not reached'
        : a.skipped
            ? 'Skipped'
            : e == null
                ? 'Answered, not scored'
                : 'Scored';
    out.writeln(_row([
      i + 1,
      q.category.label,
      q.topic ?? '',
      q.isFollowUp ? 'Yes' : 'No',
      q.text,
      status,
      a != null && !a.skipped ? a.text : '',
      _num(e?.overallScore),
      _num(e?.relevance),
      _num(e?.technicalAccuracy),
      _num(e?.completeness),
      _num(e?.clarity),
      _num(e?.communication),
      _num(e?.problemSolving),
      e?.scoreRationale ?? '',
      e?.feedback ?? '',
      e?.missingConcepts.join('; ') ?? '',
      e?.mistakes.join('; ') ?? '',
      e?.suggestions.join('; ') ?? '',
      e?.improvedAnswer ?? '',
      e?.studyTopics.join('; ') ?? '',
      star(e?.starSituation),
      star(e?.starTask),
      star(e?.starAction),
      star(e?.starResult),
    ]));
  }
  return out.toString();
}

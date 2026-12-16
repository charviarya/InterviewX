import 'dart:typed_data';

import 'package:interviewx_client/interviewx_client.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../constants/interview_options.dart';
import '../constants/labels.dart';
import '../constants/rubric.dart';
import '../format.dart';

/// Who the report belongs to, for the header of the document.
class ReportOwner {
  final String name;
  final String email;
  final String? targetRole;
  const ReportOwner({required this.name, required this.email, this.targetRole});
}

/// The three fonts the PDF uses. The PDF standard fonts cannot draw most
/// non-ASCII text, so the app bundles Roboto (Latin, Greek and Cyrillic).
class ReportFonts {
  final ByteData regular;
  final ByteData bold;
  final ByteData italic;
  const ReportFonts({required this.regular, required this.bold, required this.italic});
}

/// Replaces characters the bundled font cannot draw with "?" so the PDF never
/// shows empty boxes. Covers Latin, Greek, Cyrillic and common punctuation.
String pdfSafe(String text) {
  final out = StringBuffer();
  for (final r in text.runes) {
    final ok = r == 0x09 ||
        r == 0x0A ||
        (r >= 0x20 && r <= 0x7E) ||
        (r >= 0xA0 && r <= 0x24F) ||
        (r >= 0x370 && r <= 0x52F) ||
        (r >= 0x2010 && r <= 0x2027) ||
        (r >= 0x2030 && r <= 0x205E) ||
        r == 0x20AC ||
        r == 0x20B9 ||
        r == 0x2122 ||
        r == 0x2212;
    if (ok) {
      out.writeCharCode(r);
    } else if (r == 0x0D || r == 0x200B || r == 0x200C || r == 0x200D || r == 0xFEFF) {
      // Carriage returns and zero-width characters are dropped.
    } else {
      out.write('?');
    }
  }
  return out.toString();
}

const _ink = PdfColor.fromInt(0xFF1B2140);
const _muted = PdfColor.fromInt(0xFF5B6280);
const _brand = PdfColor.fromInt(0xFF6C4DF6);
const _line = PdfColor.fromInt(0xFFD9DCEA);
const _soft = PdfColor.fromInt(0xFFF3F1FE);

PdfColor _bandColor(double score) => switch (scoreBand(score)) {
      ScoreBand.strong => const PdfColor.fromInt(0xFF1F9D6B),
      ScoreBand.solid => const PdfColor.fromInt(0xFF3B6FE0),
      ScoreBand.partial => const PdfColor.fromInt(0xFFC98A0B),
      ScoreBand.weak => const PdfColor.fromInt(0xFFD64545),
    };

String _score(double v) => v.toStringAsFixed(v == v.roundToDouble() ? 0 : 1);

/// Builds the report as a PDF. Only a finished report can be exported.
Future<Uint8List> buildReportPdf(
  ReportView view,
  ReportOwner owner,
  ReportFonts fonts, {
  DateTime? generatedAt,
}) async {
  final report = view.report;
  if (report == null) {
    throw ArgumentError('A report must be built before it can be exported.');
  }
  final s = view.session;
  final theme = pw.ThemeData.withFont(
    base: pw.Font.ttf(fonts.regular),
    bold: pw.Font.ttf(fonts.bold),
    italic: pw.Font.ttf(fonts.italic),
    boldItalic: pw.Font.ttf(fonts.bold),
  );

  pw.Widget text(String t, {double size = 10, bool bold = false, bool italic = false, PdfColor color = _ink}) =>
      pw.Text(
        pdfSafe(t),
        style: pw.TextStyle(
          fontSize: size,
          color: color,
          fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
          fontStyle: italic ? pw.FontStyle.italic : pw.FontStyle.normal,
          lineSpacing: 2,
        ),
      );

  pw.Widget heading(String t) => pw.Padding(
        padding: const pw.EdgeInsets.only(top: 14, bottom: 6),
        child: text(t, size: 13, bold: true, color: _brand),
      );

  pw.Widget label(String t) => pw.Padding(
        padding: const pw.EdgeInsets.only(top: 6, bottom: 2),
        child: text(t, size: 8.5, bold: true, color: _muted),
      );

  pw.Widget bullets(List<String> items) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          for (final i in items)
            pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 2),
              child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                pw.SizedBox(width: 10, child: text('-', color: _muted)),
                pw.Expanded(child: text(i)),
              ]),
            ),
        ],
      );

  pw.Widget bar(String name, double score) => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 4),
        child: pw.Row(children: [
          pw.SizedBox(width: 130, child: text(name, size: 9.5)),
          pw.Container(
            width: 200,
            height: 6,
            color: _line,
            child: pw.Align(
              alignment: pw.Alignment.centerLeft,
              child: pw.Container(width: 200 * (score / 100).clamp(0.0, 1.0), height: 6, color: _bandColor(score)),
            ),
          ),
          pw.SizedBox(width: 8),
          text(_score(score), size: 9.5, bold: true),
        ]),
      );

  pw.Widget kv(String k, String v) => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 3),
        child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.SizedBox(width: 110, child: text(k, color: _muted)),
          pw.Expanded(child: text(v)),
        ]),
      );

  final answered = view.items.where((i) => i.answer != null && !i.answer!.skipped).length;
  final scored = view.items.where((i) => i.evaluation != null).length;
  final topics = report.topicScores.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
  final generated = generatedAt ?? DateTime.now();

  final summarySource = report.source == ContentSource.ai
      ? 'Summary written by AI${report.model == null ? '' : ' (${report.model})'} from the calculated scores.'
      : 'Summary calculated from the scores; not written by an AI.';

  final doc = pw.Document(
    title: 'InterviewX report: ${pdfSafe(s.title)}',
    author: 'InterviewX',
    creator: 'InterviewX',
  );

  doc.addPage(
    pw.MultiPage(
      theme: theme,
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.fromLTRB(40, 40, 40, 48),
      footer: (ctx) => pw.Container(
        padding: const pw.EdgeInsets.only(top: 6),
        decoration: const pw.BoxDecoration(border: pw.Border(top: pw.BorderSide(color: _line))),
        child: pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
          text('InterviewX. Practice feedback on written answers; not a hiring decision.',
              size: 8, color: _muted),
          text('Page ${ctx.pageNumber} of ${ctx.pagesCount}', size: 8, color: _muted),
        ]),
      ),
      build: (ctx) => [
        pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
          text('InterviewX', size: 20, bold: true, color: _brand),
          text('Interview report', size: 12, color: _muted),
        ]),
        pw.SizedBox(height: 4),
        text(s.title, size: 16, bold: true),
        pw.SizedBox(height: 2),
        text('Generated ${formatDate(generated)}', size: 9, color: _muted),

        heading('Candidate'),
        kv('Name', owner.name),
        kv('Email', owner.email),
        if (owner.targetRole != null && owner.targetRole!.isNotEmpty) kv('Target role', owner.targetRole!),

        heading('Interview'),
        kv('Job role', s.jobRole),
        kv('Type', s.interviewType.label),
        kv('Difficulty', s.difficulty.label),
        kv('Experience level', s.experienceLevel.label),
        kv('Date', formatDate(s.completedAt ?? s.startedAt)),
        kv('Duration used', '${formatDuration(s.elapsedSeconds)} of ${s.durationMinutes} min'),
        kv('Status', s.status.label),
        kv('Questions', '${view.items.length} asked, $answered answered, $scored scored'),
        kv('Question source', s.questionSource.label),

        heading('Overall performance'),
        pw.Container(
          padding: const pw.EdgeInsets.all(14),
          decoration: pw.BoxDecoration(color: _soft, borderRadius: pw.BorderRadius.circular(8)),
          child: pw.Row(children: [
            pw.Column(children: [
              pw.Text(_score(report.overallScore),
                  style: pw.TextStyle(
                      fontSize: 34,
                      fontWeight: pw.FontWeight.bold,
                      color: _bandColor(report.overallScore))),
              text('${scoreBand(report.overallScore).label} (out of 100)', size: 9, color: _muted),
            ]),
            pw.SizedBox(width: 28),
            pw.Expanded(
              child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                if (report.technicalScore != null) kv('Technical', _score(report.technicalScore!)),
                if (report.hrScore != null) kv('HR and behavioral', _score(report.hrScore!)),
                if (report.communicationScore != null) kv('Communication', _score(report.communicationScore!)),
              ]),
            ),
          ]),
        ),
        pw.SizedBox(height: 8),
        text(report.summary),
        pw.SizedBox(height: 3),
        text(summarySource, size: 8.5, italic: true, color: _muted),

        if (report.strengths.isNotEmpty) ...[heading('Strengths'), bullets(report.strengths)],
        if (report.weaknesses.isNotEmpty) ...[heading('Areas to improve'), bullets(report.weaknesses)],
        if (report.recommendations.isNotEmpty) ...[
          heading('Recommended next steps'),
          bullets(report.recommendations),
        ],

        heading('Rubric averages'),
        for (final k in rubricDimensions.keys)
          if (view.dimensionAverages[k] != null) bar(rubricDimensions[k]!.label, view.dimensionAverages[k]!),
        pw.SizedBox(height: 2),
        text(
          'Each answer is scored 0-100 on up to six dimensions. The overall score of an answer is a '
          'weighted average calculated by the app (${[
            for (final e in rubricWeights.entries) '${rubricDimensions[e.key]!.label} ${e.value}%'
          ].join(', ')}); dimensions that do not apply are left out. Communication feedback reflects '
          'the written answer only, not confidence, personality, honesty or intelligence.',
          size: 8.5,
          color: _muted,
        ),

        if (topics.length > 1) ...[
          heading('Topic scores'),
          for (final t in topics) bar(t.key, t.value),
        ],

        heading('Questions and answers'),
        for (var i = 0; i < view.items.length; i++) ..._questionBlock(i + 1, view.items[i], text, label, bullets, bar),
      ],
    ),
  );

  return doc.save();
}

List<pw.Widget> _questionBlock(
  int number,
  ReportItem item,
  pw.Widget Function(String, {double size, bool bold, bool italic, PdfColor color}) text,
  pw.Widget Function(String) label,
  pw.Widget Function(List<String>) bullets,
  pw.Widget Function(String, double) bar,
) {
  final q = item.question;
  final a = item.answer;
  final e = item.evaluation;
  final status = e != null
      ? '${_score(e.overallScore)}/100'
      : a == null
          ? 'Not reached'
          : a.skipped
              ? 'Skipped'
              : 'Not scored';

  return [
    pw.Container(
      margin: const pw.EdgeInsets.only(top: 10),
      padding: const pw.EdgeInsets.only(top: 8),
      decoration: const pw.BoxDecoration(border: pw.Border(top: pw.BorderSide(color: _line))),
      child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Expanded(child: text('$number. ${q.text}', size: 10.5, bold: true)),
        pw.SizedBox(width: 10),
        text(status, size: 10.5, bold: true, color: e != null ? _bandColor(e.overallScore) : _muted),
      ]),
    ),
    pw.SizedBox(height: 2),
    text(
      [q.category.label, if (q.isFollowUp) 'Follow-up', if (q.topic != null && q.topic!.isNotEmpty) q.topic!]
          .join('  |  '),
      size: 8.5,
      color: _muted,
    ),
    if (a != null && !a.skipped) ...[label('YOUR ANSWER'), text(a.text)] else
      text(a == null ? 'This question was not reached.' : 'This question was skipped.',
          italic: true, color: _muted),
    if (e != null) ...[
      label('SCORES'),
      for (final k in rubricDimensions.keys) ...[
        if (_dim(e, k) != null) bar(rubricDimensions[k]!.label, _dim(e, k)!.toDouble()),
      ],
      label('HOW THIS WAS SCORED'),
      text(e.scoreRationale),
      label('FEEDBACK'),
      text(e.feedback),
      if (e.positives.isNotEmpty) ...[label('WHAT WENT WELL'), bullets(e.positives)],
      if (e.missingConcepts.isNotEmpty) ...[label('MISSING CONCEPTS'), bullets(e.missingConcepts)],
      if (e.mistakes.isNotEmpty) ...[label('MISTAKES'), bullets(e.mistakes)],
      if (e.suggestions.isNotEmpty) ...[label('HOW TO IMPROVE'), bullets(e.suggestions)],
      if (e.starSituation != null && e.starTask != null && e.starAction != null && e.starResult != null) ...[
        label('STAR STRUCTURE'),
        text('Situation: ${starLabel(e.starSituation!)}   Task: ${starLabel(e.starTask!)}   '
            'Action: ${starLabel(e.starAction!)}   Result: ${starLabel(e.starResult!)}'),
        if (e.starFeedback != null) text(e.starFeedback!, color: _muted),
      ],
      label('EXAMPLE OF AN IMPROVED ANSWER'),
      text(e.improvedAnswer),
      if (e.studyTopics.isNotEmpty) ...[label('TOPICS TO STUDY'), text(e.studyTopics.join(', '))],
    ],
    if (item.referenceAnswer != null) ...[label('REFERENCE ANSWER (QUESTION BANK)'), text(item.referenceAnswer!)],
  ];
}

int? _dim(AnswerEvaluation e, String key) => switch (key) {
      'relevance' => e.relevance,
      'technicalAccuracy' => e.technicalAccuracy,
      'completeness' => e.completeness,
      'clarity' => e.clarity,
      'communication' => e.communication,
      'problemSolving' => e.problemSolving,
      _ => null,
    };

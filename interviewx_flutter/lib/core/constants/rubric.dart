import 'package:flutter/material.dart';

/// Names and explanations of the six scoring dimensions, in display order.
const rubricDimensions = <String, ({String label, String meaning})>{
  'relevance': (label: 'Relevance', meaning: 'Does the answer address what was asked?'),
  'technicalAccuracy': (label: 'Technical accuracy', meaning: 'Are the facts and technical claims correct?'),
  'completeness': (label: 'Completeness', meaning: 'Are the key points an interviewer expects covered?'),
  'clarity': (label: 'Clarity', meaning: 'Is it organised and easy to follow?'),
  'communication': (label: 'Communication', meaning: 'Precise wording, structure, fitting detail and examples in the written answer.'),
  'problemSolving': (label: 'Problem solving', meaning: 'Is the reasoning shown: steps, trade-offs, alternatives?'),
};

/// Share of each dimension in an answer's overall score. The server calculates
/// the score; this only explains it, so keep it in step with
/// `EvaluationParser.weights` on the server.
const rubricWeights = <String, int>{
  'relevance': 20,
  'technicalAccuracy': 25,
  'completeness': 20,
  'clarity': 10,
  'communication': 10,
  'problemSolving': 15,
};

enum ScoreBand { strong, solid, partial, weak }

/// The bands the AI is told to use when scoring (see the evaluation prompt).
ScoreBand scoreBand(double score) {
  if (score >= 80) return ScoreBand.strong;
  if (score >= 60) return ScoreBand.solid;
  if (score >= 40) return ScoreBand.partial;
  return ScoreBand.weak;
}

extension ScoreBandLabel on ScoreBand {
  String get label => switch (this) {
        ScoreBand.strong => 'Strong',
        ScoreBand.solid => 'Solid',
        ScoreBand.partial => 'Partial',
        ScoreBand.weak => 'Needs work',
      };
}

/// STAR parts: 0 = missing, 1 = partly covered, 2 = clearly covered.
String starLabel(int v) => switch (v) { 2 => 'Clear', 1 => 'Partly', _ => 'Missing' };

const starParts = <String>['Situation', 'Task', 'Action', 'Result'];

IconData starIcon(int v) => switch (v) {
      2 => Icons.check_circle,
      1 => Icons.timelapse,
      _ => Icons.cancel_outlined,
    };

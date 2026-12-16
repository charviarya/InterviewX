/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:interviewx_client/src/protocol/protocol.dart' as _i2oid16p;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../dto/progress_point.dart' as _iuopb7fm;
import '../dto/score_bucket.dart' as _iqq3rd77;
import '../dto/topic_stat.dart' as _i8yf5lhl;
import '../enums/analytics_range.dart' as _i6jr14vb;

/// Everything the analytics page shows for one date range. Built from the
/// caller's own interviews and evaluated answers; nothing is invented. A score
/// is null when there is nothing to average.
abstract class AnalyticsData
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AnalyticsData._({
    required this.range,
    required this.interviewsStarted,
    required this.interviewsCompleted,
    this.completionRate,
    required this.scoredInterviews,
    this.averageInterviewScore,
    required this.practiceSeconds,
    required this.questionsAnswered,
    required this.answersEvaluated,
    this.averageAnswerScore,
    this.technicalScore,
    required this.technicalAnswers,
    this.hrScore,
    required this.hrAnswers,
    this.communicationScore,
    required this.aiScoredAnswers,
    required this.calculatedAnswers,
    int? demoAnswers,
    required this.performance,
    required this.scoreDistribution,
    required this.topics,
    required this.strongestTopics,
    required this.weakestTopics,
    required this.activity,
    required this.activityUnit,
  }) : demoAnswers = demoAnswers ?? 0;

  factory AnalyticsData({
    required _i6jr14vb.AnalyticsRange range,
    required int interviewsStarted,
    required int interviewsCompleted,
    double? completionRate,
    required int scoredInterviews,
    double? averageInterviewScore,
    required int practiceSeconds,
    required int questionsAnswered,
    required int answersEvaluated,
    double? averageAnswerScore,
    double? technicalScore,
    required int technicalAnswers,
    double? hrScore,
    required int hrAnswers,
    double? communicationScore,
    required int aiScoredAnswers,
    required int calculatedAnswers,
    int? demoAnswers,
    required List<_iuopb7fm.ProgressPoint> performance,
    required List<_iqq3rd77.ScoreBucket> scoreDistribution,
    required List<_i8yf5lhl.TopicStat> topics,
    required List<_i8yf5lhl.TopicStat> strongestTopics,
    required List<_i8yf5lhl.TopicStat> weakestTopics,
    required List<_iuopb7fm.ProgressPoint> activity,
    required String activityUnit,
  }) = _AnalyticsDataImpl;

  factory AnalyticsData.fromJson(Map<String, dynamic> jsonSerialization) {
    return AnalyticsData(
      range: _i6jr14vb.AnalyticsRange.fromJson(
        (jsonSerialization['range'] as String),
      ),
      interviewsStarted: jsonSerialization['interviewsStarted'] as int,
      interviewsCompleted: jsonSerialization['interviewsCompleted'] as int,
      completionRate: (jsonSerialization['completionRate'] as num?)?.toDouble(),
      scoredInterviews: jsonSerialization['scoredInterviews'] as int,
      averageInterviewScore:
          (jsonSerialization['averageInterviewScore'] as num?)?.toDouble(),
      practiceSeconds: jsonSerialization['practiceSeconds'] as int,
      questionsAnswered: jsonSerialization['questionsAnswered'] as int,
      answersEvaluated: jsonSerialization['answersEvaluated'] as int,
      averageAnswerScore: (jsonSerialization['averageAnswerScore'] as num?)
          ?.toDouble(),
      technicalScore: (jsonSerialization['technicalScore'] as num?)?.toDouble(),
      technicalAnswers: jsonSerialization['technicalAnswers'] as int,
      hrScore: (jsonSerialization['hrScore'] as num?)?.toDouble(),
      hrAnswers: jsonSerialization['hrAnswers'] as int,
      communicationScore: (jsonSerialization['communicationScore'] as num?)
          ?.toDouble(),
      aiScoredAnswers: jsonSerialization['aiScoredAnswers'] as int,
      calculatedAnswers: jsonSerialization['calculatedAnswers'] as int,
      demoAnswers: jsonSerialization['demoAnswers'] as int?,
      performance: _i2oid16p.Protocol()
          .deserialize<List<_iuopb7fm.ProgressPoint>>(
            jsonSerialization['performance'],
          ),
      scoreDistribution: _i2oid16p.Protocol()
          .deserialize<List<_iqq3rd77.ScoreBucket>>(
            jsonSerialization['scoreDistribution'],
          ),
      topics: _i2oid16p.Protocol().deserialize<List<_i8yf5lhl.TopicStat>>(
        jsonSerialization['topics'],
      ),
      strongestTopics: _i2oid16p.Protocol()
          .deserialize<List<_i8yf5lhl.TopicStat>>(
            jsonSerialization['strongestTopics'],
          ),
      weakestTopics: _i2oid16p.Protocol()
          .deserialize<List<_i8yf5lhl.TopicStat>>(
            jsonSerialization['weakestTopics'],
          ),
      activity: _i2oid16p.Protocol().deserialize<List<_iuopb7fm.ProgressPoint>>(
        jsonSerialization['activity'],
      ),
      activityUnit: jsonSerialization['activityUnit'] as String,
    );
  }

  _i6jr14vb.AnalyticsRange range;

  int interviewsStarted;

  int interviewsCompleted;

  double? completionRate;

  int scoredInterviews;

  double? averageInterviewScore;

  int practiceSeconds;

  int questionsAnswered;

  int answersEvaluated;

  double? averageAnswerScore;

  double? technicalScore;

  int technicalAnswers;

  double? hrScore;

  int hrAnswers;

  double? communicationScore;

  int aiScoredAnswers;

  int calculatedAnswers;

  int demoAnswers;

  List<_iuopb7fm.ProgressPoint> performance;

  List<_iqq3rd77.ScoreBucket> scoreDistribution;

  List<_i8yf5lhl.TopicStat> topics;

  List<_i8yf5lhl.TopicStat> strongestTopics;

  List<_i8yf5lhl.TopicStat> weakestTopics;

  List<_iuopb7fm.ProgressPoint> activity;

  String activityUnit;

  /// Returns a shallow copy of this [AnalyticsData]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AnalyticsData copyWith({
    _i6jr14vb.AnalyticsRange? range,
    int? interviewsStarted,
    int? interviewsCompleted,
    double? completionRate,
    int? scoredInterviews,
    double? averageInterviewScore,
    int? practiceSeconds,
    int? questionsAnswered,
    int? answersEvaluated,
    double? averageAnswerScore,
    double? technicalScore,
    int? technicalAnswers,
    double? hrScore,
    int? hrAnswers,
    double? communicationScore,
    int? aiScoredAnswers,
    int? calculatedAnswers,
    int? demoAnswers,
    List<_iuopb7fm.ProgressPoint>? performance,
    List<_iqq3rd77.ScoreBucket>? scoreDistribution,
    List<_i8yf5lhl.TopicStat>? topics,
    List<_i8yf5lhl.TopicStat>? strongestTopics,
    List<_i8yf5lhl.TopicStat>? weakestTopics,
    List<_iuopb7fm.ProgressPoint>? activity,
    String? activityUnit,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AnalyticsData',
      'range': range.toJson(),
      'interviewsStarted': interviewsStarted,
      'interviewsCompleted': interviewsCompleted,
      if (completionRate != null) 'completionRate': completionRate,
      'scoredInterviews': scoredInterviews,
      if (averageInterviewScore != null)
        'averageInterviewScore': averageInterviewScore,
      'practiceSeconds': practiceSeconds,
      'questionsAnswered': questionsAnswered,
      'answersEvaluated': answersEvaluated,
      if (averageAnswerScore != null) 'averageAnswerScore': averageAnswerScore,
      if (technicalScore != null) 'technicalScore': technicalScore,
      'technicalAnswers': technicalAnswers,
      if (hrScore != null) 'hrScore': hrScore,
      'hrAnswers': hrAnswers,
      if (communicationScore != null) 'communicationScore': communicationScore,
      'aiScoredAnswers': aiScoredAnswers,
      'calculatedAnswers': calculatedAnswers,
      'demoAnswers': demoAnswers,
      'performance': performance.toJson(valueToJson: (v) => v.toJson()),
      'scoreDistribution': scoreDistribution.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'topics': topics.toJson(valueToJson: (v) => v.toJson()),
      'strongestTopics': strongestTopics.toJson(valueToJson: (v) => v.toJson()),
      'weakestTopics': weakestTopics.toJson(valueToJson: (v) => v.toJson()),
      'activity': activity.toJson(valueToJson: (v) => v.toJson()),
      'activityUnit': activityUnit,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AnalyticsData',
      'range': range.toJson(),
      'interviewsStarted': interviewsStarted,
      'interviewsCompleted': interviewsCompleted,
      if (completionRate != null) 'completionRate': completionRate,
      'scoredInterviews': scoredInterviews,
      if (averageInterviewScore != null)
        'averageInterviewScore': averageInterviewScore,
      'practiceSeconds': practiceSeconds,
      'questionsAnswered': questionsAnswered,
      'answersEvaluated': answersEvaluated,
      if (averageAnswerScore != null) 'averageAnswerScore': averageAnswerScore,
      if (technicalScore != null) 'technicalScore': technicalScore,
      'technicalAnswers': technicalAnswers,
      if (hrScore != null) 'hrScore': hrScore,
      'hrAnswers': hrAnswers,
      if (communicationScore != null) 'communicationScore': communicationScore,
      'aiScoredAnswers': aiScoredAnswers,
      'calculatedAnswers': calculatedAnswers,
      'demoAnswers': demoAnswers,
      'performance': performance.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'scoreDistribution': scoreDistribution.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'topics': topics.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'strongestTopics': strongestTopics.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'weakestTopics': weakestTopics.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'activity': activity.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'activityUnit': activityUnit,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AnalyticsDataImpl extends AnalyticsData {
  _AnalyticsDataImpl({
    required _i6jr14vb.AnalyticsRange range,
    required int interviewsStarted,
    required int interviewsCompleted,
    double? completionRate,
    required int scoredInterviews,
    double? averageInterviewScore,
    required int practiceSeconds,
    required int questionsAnswered,
    required int answersEvaluated,
    double? averageAnswerScore,
    double? technicalScore,
    required int technicalAnswers,
    double? hrScore,
    required int hrAnswers,
    double? communicationScore,
    required int aiScoredAnswers,
    required int calculatedAnswers,
    int? demoAnswers,
    required List<_iuopb7fm.ProgressPoint> performance,
    required List<_iqq3rd77.ScoreBucket> scoreDistribution,
    required List<_i8yf5lhl.TopicStat> topics,
    required List<_i8yf5lhl.TopicStat> strongestTopics,
    required List<_i8yf5lhl.TopicStat> weakestTopics,
    required List<_iuopb7fm.ProgressPoint> activity,
    required String activityUnit,
  }) : super._(
         range: range,
         interviewsStarted: interviewsStarted,
         interviewsCompleted: interviewsCompleted,
         completionRate: completionRate,
         scoredInterviews: scoredInterviews,
         averageInterviewScore: averageInterviewScore,
         practiceSeconds: practiceSeconds,
         questionsAnswered: questionsAnswered,
         answersEvaluated: answersEvaluated,
         averageAnswerScore: averageAnswerScore,
         technicalScore: technicalScore,
         technicalAnswers: technicalAnswers,
         hrScore: hrScore,
         hrAnswers: hrAnswers,
         communicationScore: communicationScore,
         aiScoredAnswers: aiScoredAnswers,
         calculatedAnswers: calculatedAnswers,
         demoAnswers: demoAnswers,
         performance: performance,
         scoreDistribution: scoreDistribution,
         topics: topics,
         strongestTopics: strongestTopics,
         weakestTopics: weakestTopics,
         activity: activity,
         activityUnit: activityUnit,
       );

  /// Returns a shallow copy of this [AnalyticsData]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AnalyticsData copyWith({
    _i6jr14vb.AnalyticsRange? range,
    int? interviewsStarted,
    int? interviewsCompleted,
    Object? completionRate = _Undefined,
    int? scoredInterviews,
    Object? averageInterviewScore = _Undefined,
    int? practiceSeconds,
    int? questionsAnswered,
    int? answersEvaluated,
    Object? averageAnswerScore = _Undefined,
    Object? technicalScore = _Undefined,
    int? technicalAnswers,
    Object? hrScore = _Undefined,
    int? hrAnswers,
    Object? communicationScore = _Undefined,
    int? aiScoredAnswers,
    int? calculatedAnswers,
    int? demoAnswers,
    List<_iuopb7fm.ProgressPoint>? performance,
    List<_iqq3rd77.ScoreBucket>? scoreDistribution,
    List<_i8yf5lhl.TopicStat>? topics,
    List<_i8yf5lhl.TopicStat>? strongestTopics,
    List<_i8yf5lhl.TopicStat>? weakestTopics,
    List<_iuopb7fm.ProgressPoint>? activity,
    String? activityUnit,
  }) {
    return AnalyticsData(
      range: range ?? this.range,
      interviewsStarted: interviewsStarted ?? this.interviewsStarted,
      interviewsCompleted: interviewsCompleted ?? this.interviewsCompleted,
      completionRate: completionRate is double?
          ? completionRate
          : this.completionRate,
      scoredInterviews: scoredInterviews ?? this.scoredInterviews,
      averageInterviewScore: averageInterviewScore is double?
          ? averageInterviewScore
          : this.averageInterviewScore,
      practiceSeconds: practiceSeconds ?? this.practiceSeconds,
      questionsAnswered: questionsAnswered ?? this.questionsAnswered,
      answersEvaluated: answersEvaluated ?? this.answersEvaluated,
      averageAnswerScore: averageAnswerScore is double?
          ? averageAnswerScore
          : this.averageAnswerScore,
      technicalScore: technicalScore is double?
          ? technicalScore
          : this.technicalScore,
      technicalAnswers: technicalAnswers ?? this.technicalAnswers,
      hrScore: hrScore is double? ? hrScore : this.hrScore,
      hrAnswers: hrAnswers ?? this.hrAnswers,
      communicationScore: communicationScore is double?
          ? communicationScore
          : this.communicationScore,
      aiScoredAnswers: aiScoredAnswers ?? this.aiScoredAnswers,
      calculatedAnswers: calculatedAnswers ?? this.calculatedAnswers,
      demoAnswers: demoAnswers ?? this.demoAnswers,
      performance:
          performance ?? this.performance.map((e0) => e0.copyWith()).toList(),
      scoreDistribution:
          scoreDistribution ??
          this.scoreDistribution.map((e0) => e0.copyWith()).toList(),
      topics: topics ?? this.topics.map((e0) => e0.copyWith()).toList(),
      strongestTopics:
          strongestTopics ??
          this.strongestTopics.map((e0) => e0.copyWith()).toList(),
      weakestTopics:
          weakestTopics ??
          this.weakestTopics.map((e0) => e0.copyWith()).toList(),
      activity: activity ?? this.activity.map((e0) => e0.copyWith()).toList(),
      activityUnit: activityUnit ?? this.activityUnit,
    );
  }
}

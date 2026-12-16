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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'enums/content_source.dart' as _ivdjcbga;
import 'interview_answer.dart' as _ix4ig0iz;
import 'interview_session.dart' as _i9n1b78p;

/// Rubric evaluation of one answer. Scores are 0-100. technicalAccuracy and
/// problemSolving are null when the question does not call for them (for example
/// an HR question). STAR parts are 0 = missing, 1 = partly, 2 = clearly covered.
abstract class AnswerEvaluation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AnswerEvaluation._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.interviewId,
    this.interview,
    required this.answerId,
    this.answer,
    required this.relevance,
    this.technicalAccuracy,
    required this.completeness,
    required this.clarity,
    required this.communication,
    this.problemSolving,
    required this.overallScore,
    required this.scoreRationale,
    required this.feedback,
    required this.positives,
    required this.missingConcepts,
    required this.mistakes,
    required this.suggestions,
    required this.improvedAnswer,
    required this.studyTopics,
    this.starSituation,
    this.starTask,
    this.starAction,
    this.starResult,
    this.starFeedback,
    required this.source,
    this.model,
    this.promptTokens,
    this.completionTokens,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory AnswerEvaluation({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int interviewId,
    _i9n1b78p.InterviewSession? interview,
    required int answerId,
    _ix4ig0iz.InterviewAnswer? answer,
    required int relevance,
    int? technicalAccuracy,
    required int completeness,
    required int clarity,
    required int communication,
    int? problemSolving,
    required double overallScore,
    required String scoreRationale,
    required String feedback,
    required List<String> positives,
    required List<String> missingConcepts,
    required List<String> mistakes,
    required List<String> suggestions,
    required String improvedAnswer,
    required List<String> studyTopics,
    int? starSituation,
    int? starTask,
    int? starAction,
    int? starResult,
    String? starFeedback,
    required _ivdjcbga.ContentSource source,
    String? model,
    int? promptTokens,
    int? completionTokens,
    DateTime? createdAt,
  }) = _AnswerEvaluationImpl;

  factory AnswerEvaluation.fromJson(Map<String, dynamic> jsonSerialization) {
    return AnswerEvaluation(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      interviewId: jsonSerialization['interviewId'] as int,
      interview: jsonSerialization['interview'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_i9n1b78p.InterviewSession>(
              jsonSerialization['interview'],
            ),
      answerId: jsonSerialization['answerId'] as int,
      answer: jsonSerialization['answer'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_ix4ig0iz.InterviewAnswer>(
              jsonSerialization['answer'],
            ),
      relevance: jsonSerialization['relevance'] as int,
      technicalAccuracy: jsonSerialization['technicalAccuracy'] as int?,
      completeness: jsonSerialization['completeness'] as int,
      clarity: jsonSerialization['clarity'] as int,
      communication: jsonSerialization['communication'] as int,
      problemSolving: jsonSerialization['problemSolving'] as int?,
      overallScore: (jsonSerialization['overallScore'] as num).toDouble(),
      scoreRationale: jsonSerialization['scoreRationale'] as String,
      feedback: jsonSerialization['feedback'] as String,
      positives: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['positives'],
      ),
      missingConcepts: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['missingConcepts'],
      ),
      mistakes: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['mistakes'],
      ),
      suggestions: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['suggestions'],
      ),
      improvedAnswer: jsonSerialization['improvedAnswer'] as String,
      studyTopics: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['studyTopics'],
      ),
      starSituation: jsonSerialization['starSituation'] as int?,
      starTask: jsonSerialization['starTask'] as int?,
      starAction: jsonSerialization['starAction'] as int?,
      starResult: jsonSerialization['starResult'] as int?,
      starFeedback: jsonSerialization['starFeedback'] as String?,
      source: _ivdjcbga.ContentSource.fromJson(
        (jsonSerialization['source'] as String),
      ),
      model: jsonSerialization['model'] as String?,
      promptTokens: jsonSerialization['promptTokens'] as int?,
      completionTokens: jsonSerialization['completionTokens'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  int interviewId;

  _i9n1b78p.InterviewSession? interview;

  int answerId;

  _ix4ig0iz.InterviewAnswer? answer;

  int relevance;

  int? technicalAccuracy;

  int completeness;

  int clarity;

  int communication;

  int? problemSolving;

  double overallScore;

  String scoreRationale;

  String feedback;

  List<String> positives;

  List<String> missingConcepts;

  List<String> mistakes;

  List<String> suggestions;

  String improvedAnswer;

  List<String> studyTopics;

  int? starSituation;

  int? starTask;

  int? starAction;

  int? starResult;

  String? starFeedback;

  _ivdjcbga.ContentSource source;

  String? model;

  int? promptTokens;

  int? completionTokens;

  DateTime createdAt;

  /// Returns a shallow copy of this [AnswerEvaluation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AnswerEvaluation copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedAnswerEvaluation$authUser(),
    int? interviewId,
    _i9n1b78p.InterviewSession? interview =
        const _UndefinedAnswerEvaluation$interview(),
    int? answerId,
    _ix4ig0iz.InterviewAnswer? answer =
        const _UndefinedAnswerEvaluation$answer(),
    int? relevance,
    int? technicalAccuracy,
    int? completeness,
    int? clarity,
    int? communication,
    int? problemSolving,
    double? overallScore,
    String? scoreRationale,
    String? feedback,
    List<String>? positives,
    List<String>? missingConcepts,
    List<String>? mistakes,
    List<String>? suggestions,
    String? improvedAnswer,
    List<String>? studyTopics,
    int? starSituation,
    int? starTask,
    int? starAction,
    int? starResult,
    String? starFeedback,
    _ivdjcbga.ContentSource? source,
    String? model,
    int? promptTokens,
    int? completionTokens,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AnswerEvaluation',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'interviewId': interviewId,
      if (interview != null) 'interview': interview?.toJson(),
      'answerId': answerId,
      if (answer != null) 'answer': answer?.toJson(),
      'relevance': relevance,
      if (technicalAccuracy != null) 'technicalAccuracy': technicalAccuracy,
      'completeness': completeness,
      'clarity': clarity,
      'communication': communication,
      if (problemSolving != null) 'problemSolving': problemSolving,
      'overallScore': overallScore,
      'scoreRationale': scoreRationale,
      'feedback': feedback,
      'positives': positives.toJson(),
      'missingConcepts': missingConcepts.toJson(),
      'mistakes': mistakes.toJson(),
      'suggestions': suggestions.toJson(),
      'improvedAnswer': improvedAnswer,
      'studyTopics': studyTopics.toJson(),
      if (starSituation != null) 'starSituation': starSituation,
      if (starTask != null) 'starTask': starTask,
      if (starAction != null) 'starAction': starAction,
      if (starResult != null) 'starResult': starResult,
      if (starFeedback != null) 'starFeedback': starFeedback,
      'source': source.toJson(),
      if (model != null) 'model': model,
      if (promptTokens != null) 'promptTokens': promptTokens,
      if (completionTokens != null) 'completionTokens': completionTokens,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AnswerEvaluation',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'interviewId': interviewId,
      if (interview != null) 'interview': interview?.toJsonForProtocol(),
      'answerId': answerId,
      if (answer != null) 'answer': answer?.toJsonForProtocol(),
      'relevance': relevance,
      if (technicalAccuracy != null) 'technicalAccuracy': technicalAccuracy,
      'completeness': completeness,
      'clarity': clarity,
      'communication': communication,
      if (problemSolving != null) 'problemSolving': problemSolving,
      'overallScore': overallScore,
      'scoreRationale': scoreRationale,
      'feedback': feedback,
      'positives': positives.toJson(),
      'missingConcepts': missingConcepts.toJson(),
      'mistakes': mistakes.toJson(),
      'suggestions': suggestions.toJson(),
      'improvedAnswer': improvedAnswer,
      'studyTopics': studyTopics.toJson(),
      if (starSituation != null) 'starSituation': starSituation,
      if (starTask != null) 'starTask': starTask,
      if (starAction != null) 'starAction': starAction,
      if (starResult != null) 'starResult': starResult,
      if (starFeedback != null) 'starFeedback': starFeedback,
      'source': source.toJson(),
      if (model != null) 'model': model,
      if (promptTokens != null) 'promptTokens': promptTokens,
      if (completionTokens != null) 'completionTokens': completionTokens,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedAnswerEvaluation$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedAnswerEvaluation$authUser();
}

class _UndefinedAnswerEvaluation$interview extends _isc.UndefinedSentinel
    implements _i9n1b78p.InterviewSession {
  const _UndefinedAnswerEvaluation$interview();
}

class _UndefinedAnswerEvaluation$answer extends _isc.UndefinedSentinel
    implements _ix4ig0iz.InterviewAnswer {
  const _UndefinedAnswerEvaluation$answer();
}

class _AnswerEvaluationImpl extends AnswerEvaluation {
  _AnswerEvaluationImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int interviewId,
    _i9n1b78p.InterviewSession? interview,
    required int answerId,
    _ix4ig0iz.InterviewAnswer? answer,
    required int relevance,
    int? technicalAccuracy,
    required int completeness,
    required int clarity,
    required int communication,
    int? problemSolving,
    required double overallScore,
    required String scoreRationale,
    required String feedback,
    required List<String> positives,
    required List<String> missingConcepts,
    required List<String> mistakes,
    required List<String> suggestions,
    required String improvedAnswer,
    required List<String> studyTopics,
    int? starSituation,
    int? starTask,
    int? starAction,
    int? starResult,
    String? starFeedback,
    required _ivdjcbga.ContentSource source,
    String? model,
    int? promptTokens,
    int? completionTokens,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         interviewId: interviewId,
         interview: interview,
         answerId: answerId,
         answer: answer,
         relevance: relevance,
         technicalAccuracy: technicalAccuracy,
         completeness: completeness,
         clarity: clarity,
         communication: communication,
         problemSolving: problemSolving,
         overallScore: overallScore,
         scoreRationale: scoreRationale,
         feedback: feedback,
         positives: positives,
         missingConcepts: missingConcepts,
         mistakes: mistakes,
         suggestions: suggestions,
         improvedAnswer: improvedAnswer,
         studyTopics: studyTopics,
         starSituation: starSituation,
         starTask: starTask,
         starAction: starAction,
         starResult: starResult,
         starFeedback: starFeedback,
         source: source,
         model: model,
         promptTokens: promptTokens,
         completionTokens: completionTokens,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AnswerEvaluation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AnswerEvaluation copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedAnswerEvaluation$authUser(),
    int? interviewId,
    _i9n1b78p.InterviewSession? interview =
        const _UndefinedAnswerEvaluation$interview(),
    int? answerId,
    _ix4ig0iz.InterviewAnswer? answer =
        const _UndefinedAnswerEvaluation$answer(),
    int? relevance,
    Object? technicalAccuracy = _Undefined,
    int? completeness,
    int? clarity,
    int? communication,
    Object? problemSolving = _Undefined,
    double? overallScore,
    String? scoreRationale,
    String? feedback,
    List<String>? positives,
    List<String>? missingConcepts,
    List<String>? mistakes,
    List<String>? suggestions,
    String? improvedAnswer,
    List<String>? studyTopics,
    Object? starSituation = _Undefined,
    Object? starTask = _Undefined,
    Object? starAction = _Undefined,
    Object? starResult = _Undefined,
    Object? starFeedback = _Undefined,
    _ivdjcbga.ContentSource? source,
    Object? model = _Undefined,
    Object? promptTokens = _Undefined,
    Object? completionTokens = _Undefined,
    DateTime? createdAt,
  }) {
    return AnswerEvaluation(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      interviewId: interviewId ?? this.interviewId,
      interview: interview is _isc.UndefinedSentinel
          ? this.interview?.copyWith()
          : interview,
      answerId: answerId ?? this.answerId,
      answer: answer is _isc.UndefinedSentinel
          ? this.answer?.copyWith()
          : answer,
      relevance: relevance ?? this.relevance,
      technicalAccuracy: technicalAccuracy is int?
          ? technicalAccuracy
          : this.technicalAccuracy,
      completeness: completeness ?? this.completeness,
      clarity: clarity ?? this.clarity,
      communication: communication ?? this.communication,
      problemSolving: problemSolving is int?
          ? problemSolving
          : this.problemSolving,
      overallScore: overallScore ?? this.overallScore,
      scoreRationale: scoreRationale ?? this.scoreRationale,
      feedback: feedback ?? this.feedback,
      positives: positives ?? this.positives.map((e0) => e0).toList(),
      missingConcepts:
          missingConcepts ?? this.missingConcepts.map((e0) => e0).toList(),
      mistakes: mistakes ?? this.mistakes.map((e0) => e0).toList(),
      suggestions: suggestions ?? this.suggestions.map((e0) => e0).toList(),
      improvedAnswer: improvedAnswer ?? this.improvedAnswer,
      studyTopics: studyTopics ?? this.studyTopics.map((e0) => e0).toList(),
      starSituation: starSituation is int? ? starSituation : this.starSituation,
      starTask: starTask is int? ? starTask : this.starTask,
      starAction: starAction is int? ? starAction : this.starAction,
      starResult: starResult is int? ? starResult : this.starResult,
      starFeedback: starFeedback is String? ? starFeedback : this.starFeedback,
      source: source ?? this.source,
      model: model is String? ? model : this.model,
      promptTokens: promptTokens is int? ? promptTokens : this.promptTokens,
      completionTokens: completionTokens is int?
          ? completionTokens
          : this.completionTokens,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:interviewx_server/src/generated/protocol.dart' as _iip2l6mm;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'enums/content_source.dart' as _ivdjcbga;
import 'interview_answer.dart' as _ix4ig0iz;
import 'interview_session.dart' as _i9n1b78p;

/// Rubric evaluation of one answer. Scores are 0-100. technicalAccuracy and
/// problemSolving are null when the question does not call for them (for example
/// an HR question). STAR parts are 0 = missing, 1 = partly, 2 = clearly covered.
abstract class AnswerEvaluation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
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
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      interviewId: jsonSerialization['interviewId'] as int,
      interview: jsonSerialization['interview'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_i9n1b78p.InterviewSession>(
              jsonSerialization['interview'],
            ),
      answerId: jsonSerialization['answerId'] as int,
      answer: jsonSerialization['answer'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_ix4ig0iz.InterviewAnswer>(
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
      positives: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['positives'],
      ),
      missingConcepts: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['missingConcepts'],
      ),
      mistakes: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['mistakes'],
      ),
      suggestions: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['suggestions'],
      ),
      improvedAnswer: jsonSerialization['improvedAnswer'] as String,
      studyTopics: _iip2l6mm.Protocol().deserialize<List<String>>(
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = AnswerEvaluationTable();

  static const db = AnswerEvaluationRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AnswerEvaluation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AnswerEvaluation copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedAnswerEvaluation$authUser(),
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

  static AnswerEvaluationInclude include({
    _iacs.AuthUserInclude? authUser,
    _i9n1b78p.InterviewSessionInclude? interview,
    _ix4ig0iz.InterviewAnswerInclude? answer,
  }) {
    return AnswerEvaluationInclude._(
      authUser: authUser,
      interview: interview,
      answer: answer,
    );
  }

  static AnswerEvaluationIncludeList includeList({
    _is.WhereExpressionBuilder<AnswerEvaluationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnswerEvaluationTable>? orderBy,
    _is.OrderByListBuilder<AnswerEvaluationTable>? orderByList,
    AnswerEvaluationInclude? include,
  }) {
    return AnswerEvaluationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AnswerEvaluation.t),
      orderByList: orderByList?.call(AnswerEvaluation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedAnswerEvaluation$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedAnswerEvaluation$authUser();
}

class _UndefinedAnswerEvaluation$interview extends _is.UndefinedSentinel
    implements _i9n1b78p.InterviewSession {
  const _UndefinedAnswerEvaluation$interview();
}

class _UndefinedAnswerEvaluation$answer extends _is.UndefinedSentinel
    implements _ix4ig0iz.InterviewAnswer {
  const _UndefinedAnswerEvaluation$answer();
}

class _AnswerEvaluationImpl extends AnswerEvaluation {
  _AnswerEvaluationImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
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
  @_is.useResult
  @override
  AnswerEvaluation copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedAnswerEvaluation$authUser(),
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
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      interviewId: interviewId ?? this.interviewId,
      interview: interview is _is.UndefinedSentinel
          ? this.interview?.copyWith()
          : interview,
      answerId: answerId ?? this.answerId,
      answer: answer is _is.UndefinedSentinel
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

class AnswerEvaluationUpdateTable
    extends _is.UpdateTable<AnswerEvaluationTable> {
  AnswerEvaluationUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> interviewId(int value) => _is.ColumnValue(
    table.interviewId,
    value,
  );

  _is.ColumnValue<int, int> answerId(int value) => _is.ColumnValue(
    table.answerId,
    value,
  );

  _is.ColumnValue<int, int> relevance(int value) => _is.ColumnValue(
    table.relevance,
    value,
  );

  _is.ColumnValue<int, int> technicalAccuracy(int? value) => _is.ColumnValue(
    table.technicalAccuracy,
    value,
  );

  _is.ColumnValue<int, int> completeness(int value) => _is.ColumnValue(
    table.completeness,
    value,
  );

  _is.ColumnValue<int, int> clarity(int value) => _is.ColumnValue(
    table.clarity,
    value,
  );

  _is.ColumnValue<int, int> communication(int value) => _is.ColumnValue(
    table.communication,
    value,
  );

  _is.ColumnValue<int, int> problemSolving(int? value) => _is.ColumnValue(
    table.problemSolving,
    value,
  );

  _is.ColumnValue<double, double> overallScore(double value) => _is.ColumnValue(
    table.overallScore,
    value,
  );

  _is.ColumnValue<String, String> scoreRationale(String value) =>
      _is.ColumnValue(
        table.scoreRationale,
        value,
      );

  _is.ColumnValue<String, String> feedback(String value) => _is.ColumnValue(
    table.feedback,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> positives(List<String> value) =>
      _is.ColumnValue(
        table.positives,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> missingConcepts(
    List<String> value,
  ) => _is.ColumnValue(
    table.missingConcepts,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> mistakes(List<String> value) =>
      _is.ColumnValue(
        table.mistakes,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> suggestions(List<String> value) =>
      _is.ColumnValue(
        table.suggestions,
        value,
      );

  _is.ColumnValue<String, String> improvedAnswer(String value) =>
      _is.ColumnValue(
        table.improvedAnswer,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> studyTopics(List<String> value) =>
      _is.ColumnValue(
        table.studyTopics,
        value,
      );

  _is.ColumnValue<int, int> starSituation(int? value) => _is.ColumnValue(
    table.starSituation,
    value,
  );

  _is.ColumnValue<int, int> starTask(int? value) => _is.ColumnValue(
    table.starTask,
    value,
  );

  _is.ColumnValue<int, int> starAction(int? value) => _is.ColumnValue(
    table.starAction,
    value,
  );

  _is.ColumnValue<int, int> starResult(int? value) => _is.ColumnValue(
    table.starResult,
    value,
  );

  _is.ColumnValue<String, String> starFeedback(String? value) =>
      _is.ColumnValue(
        table.starFeedback,
        value,
      );

  _is.ColumnValue<_ivdjcbga.ContentSource, _ivdjcbga.ContentSource> source(
    _ivdjcbga.ContentSource value,
  ) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<String, String> model(String? value) => _is.ColumnValue(
    table.model,
    value,
  );

  _is.ColumnValue<int, int> promptTokens(int? value) => _is.ColumnValue(
    table.promptTokens,
    value,
  );

  _is.ColumnValue<int, int> completionTokens(int? value) => _is.ColumnValue(
    table.completionTokens,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class AnswerEvaluationTable extends _is.Table<int?> {
  AnswerEvaluationTable({super.tableRelation})
    : super(tableName: 'answer_evaluation') {
    updateTable = AnswerEvaluationUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    interviewId = _is.ColumnInt(
      'interviewId',
      this,
    );
    answerId = _is.ColumnInt(
      'answerId',
      this,
    );
    relevance = _is.ColumnInt(
      'relevance',
      this,
    );
    technicalAccuracy = _is.ColumnInt(
      'technicalAccuracy',
      this,
    );
    completeness = _is.ColumnInt(
      'completeness',
      this,
    );
    clarity = _is.ColumnInt(
      'clarity',
      this,
    );
    communication = _is.ColumnInt(
      'communication',
      this,
    );
    problemSolving = _is.ColumnInt(
      'problemSolving',
      this,
    );
    overallScore = _is.ColumnDouble(
      'overallScore',
      this,
    );
    scoreRationale = _is.ColumnString(
      'scoreRationale',
      this,
    );
    feedback = _is.ColumnString(
      'feedback',
      this,
    );
    positives = _is.ColumnSerializable<List<String>>(
      'positives',
      this,
    );
    missingConcepts = _is.ColumnSerializable<List<String>>(
      'missingConcepts',
      this,
    );
    mistakes = _is.ColumnSerializable<List<String>>(
      'mistakes',
      this,
    );
    suggestions = _is.ColumnSerializable<List<String>>(
      'suggestions',
      this,
    );
    improvedAnswer = _is.ColumnString(
      'improvedAnswer',
      this,
    );
    studyTopics = _is.ColumnSerializable<List<String>>(
      'studyTopics',
      this,
    );
    starSituation = _is.ColumnInt(
      'starSituation',
      this,
    );
    starTask = _is.ColumnInt(
      'starTask',
      this,
    );
    starAction = _is.ColumnInt(
      'starAction',
      this,
    );
    starResult = _is.ColumnInt(
      'starResult',
      this,
    );
    starFeedback = _is.ColumnString(
      'starFeedback',
      this,
    );
    source = _is.ColumnEnum(
      'source',
      this,
      _is.EnumSerialization.byName,
    );
    model = _is.ColumnString(
      'model',
      this,
    );
    promptTokens = _is.ColumnInt(
      'promptTokens',
      this,
    );
    completionTokens = _is.ColumnInt(
      'completionTokens',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final AnswerEvaluationUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnInt interviewId;

  _i9n1b78p.InterviewSessionTable? _interview;

  late final _is.ColumnInt answerId;

  _ix4ig0iz.InterviewAnswerTable? _answer;

  late final _is.ColumnInt relevance;

  late final _is.ColumnInt technicalAccuracy;

  late final _is.ColumnInt completeness;

  late final _is.ColumnInt clarity;

  late final _is.ColumnInt communication;

  late final _is.ColumnInt problemSolving;

  late final _is.ColumnDouble overallScore;

  late final _is.ColumnString scoreRationale;

  late final _is.ColumnString feedback;

  late final _is.ColumnSerializable<List<String>> positives;

  late final _is.ColumnSerializable<List<String>> missingConcepts;

  late final _is.ColumnSerializable<List<String>> mistakes;

  late final _is.ColumnSerializable<List<String>> suggestions;

  late final _is.ColumnString improvedAnswer;

  late final _is.ColumnSerializable<List<String>> studyTopics;

  late final _is.ColumnInt starSituation;

  late final _is.ColumnInt starTask;

  late final _is.ColumnInt starAction;

  late final _is.ColumnInt starResult;

  late final _is.ColumnString starFeedback;

  late final _is.ColumnEnum<_ivdjcbga.ContentSource> source;

  late final _is.ColumnString model;

  late final _is.ColumnInt promptTokens;

  late final _is.ColumnInt completionTokens;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: AnswerEvaluation.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  _i9n1b78p.InterviewSessionTable get interview {
    if (_interview != null) return _interview!;
    _interview = _is.createRelationTable(
      relationFieldName: 'interview',
      field: AnswerEvaluation.t.interviewId,
      foreignField: _i9n1b78p.InterviewSession.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i9n1b78p.InterviewSessionTable(tableRelation: foreignTableRelation),
    );
    return _interview!;
  }

  _ix4ig0iz.InterviewAnswerTable get answer {
    if (_answer != null) return _answer!;
    _answer = _is.createRelationTable(
      relationFieldName: 'answer',
      field: AnswerEvaluation.t.answerId,
      foreignField: _ix4ig0iz.InterviewAnswer.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ix4ig0iz.InterviewAnswerTable(tableRelation: foreignTableRelation),
    );
    return _answer!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    interviewId,
    answerId,
    relevance,
    technicalAccuracy,
    completeness,
    clarity,
    communication,
    problemSolving,
    overallScore,
    scoreRationale,
    feedback,
    positives,
    missingConcepts,
    mistakes,
    suggestions,
    improvedAnswer,
    studyTopics,
    starSituation,
    starTask,
    starAction,
    starResult,
    starFeedback,
    source,
    model,
    promptTokens,
    completionTokens,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    if (relationField == 'interview') {
      return interview;
    }
    if (relationField == 'answer') {
      return answer;
    }
    return null;
  }
}

class AnswerEvaluationInclude extends _is.IncludeObject {
  AnswerEvaluationInclude._({
    _iacs.AuthUserInclude? authUser,
    _i9n1b78p.InterviewSessionInclude? interview,
    _ix4ig0iz.InterviewAnswerInclude? answer,
  }) {
    _authUser = authUser;
    _interview = interview;
    _answer = answer;
  }

  _iacs.AuthUserInclude? _authUser;

  _i9n1b78p.InterviewSessionInclude? _interview;

  _ix4ig0iz.InterviewAnswerInclude? _answer;

  @override
  Map<String, _is.Include?> get includes => {
    'authUser': _authUser,
    'interview': _interview,
    'answer': _answer,
  };

  @override
  _is.Table<int?> get table => AnswerEvaluation.t;
}

class AnswerEvaluationIncludeList extends _is.IncludeList {
  AnswerEvaluationIncludeList._({
    _is.WhereExpressionBuilder<AnswerEvaluationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AnswerEvaluation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AnswerEvaluation.t;
}

class AnswerEvaluationRepository {
  const AnswerEvaluationRepository._();

  final attachRow = const AnswerEvaluationAttachRowRepository._();

  /// Returns a list of [AnswerEvaluation]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<AnswerEvaluation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnswerEvaluationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnswerEvaluationTable>? orderBy,
    _is.OrderByListBuilder<AnswerEvaluationTable>? orderByList,
    _is.Transaction? transaction,
    AnswerEvaluationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AnswerEvaluation>(
      where: where?.call(AnswerEvaluation.t),
      orderBy: orderBy?.call(AnswerEvaluation.t),
      orderByList: orderByList?.call(AnswerEvaluation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AnswerEvaluation]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `AnswerEvaluation.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<AnswerEvaluation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnswerEvaluationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnswerEvaluationTable>? orderBy,
    _is.OrderByListBuilder<AnswerEvaluationTable>? orderByList,
    AnswerEvaluationInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AnswerEvaluation>(
      where: where?.call(AnswerEvaluation.t),
      orderBy: orderBy?.call(AnswerEvaluation.t),
      orderByList: orderByList?.call(AnswerEvaluation.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AnswerEvaluation] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<AnswerEvaluation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnswerEvaluationTable>? where,
    int? offset,
    _is.OrderByBuilder<AnswerEvaluationTable>? orderBy,
    _is.OrderByListBuilder<AnswerEvaluationTable>? orderByList,
    _is.Transaction? transaction,
    AnswerEvaluationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AnswerEvaluation>(
      where: where?.call(AnswerEvaluation.t),
      orderBy: orderBy?.call(AnswerEvaluation.t),
      orderByList: orderByList?.call(AnswerEvaluation.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AnswerEvaluation] by its [id] or null if no such row exists.
  Future<AnswerEvaluation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    AnswerEvaluationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AnswerEvaluation>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AnswerEvaluation]s in the list and returns the inserted rows.
  ///
  /// The returned [AnswerEvaluation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AnswerEvaluation>> insert(
    _is.DatabaseSession session,
    List<AnswerEvaluation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AnswerEvaluation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AnswerEvaluation] and returns the inserted row.
  ///
  /// The returned [AnswerEvaluation] will have its `id` field set.
  Future<AnswerEvaluation> insertRow(
    _is.DatabaseSession session,
    AnswerEvaluation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AnswerEvaluation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AnswerEvaluation]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [AnswerEvaluation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AnswerEvaluation>> upsert(
    _is.DatabaseSession session,
    List<AnswerEvaluation> rows, {
    required _is.ColumnSelections<AnswerEvaluationTable> conflictColumns,
    _is.ColumnSelections<AnswerEvaluationTable>? updateColumns,
    _is.WhereExpressionBuilder<AnswerEvaluationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AnswerEvaluation>(
      rows,
      conflictColumns: conflictColumns(AnswerEvaluation.t),
      updateColumns: updateColumns?.call(AnswerEvaluation.t),
      updateWhere: updateWhere?.call(AnswerEvaluation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AnswerEvaluation] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [AnswerEvaluation] will have its `id` field set.
  Future<AnswerEvaluation?> upsertRow(
    _is.DatabaseSession session,
    AnswerEvaluation row, {
    required _is.ColumnSelections<AnswerEvaluationTable> conflictColumns,
    _is.ColumnSelections<AnswerEvaluationTable>? updateColumns,
    _is.WhereExpressionBuilder<AnswerEvaluationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AnswerEvaluation>(
      row,
      conflictColumns: conflictColumns(AnswerEvaluation.t),
      updateColumns: updateColumns?.call(AnswerEvaluation.t),
      updateWhere: updateWhere?.call(AnswerEvaluation.t),
      transaction: transaction,
    );
  }

  /// Updates all [AnswerEvaluation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AnswerEvaluation>> update(
    _is.DatabaseSession session,
    List<AnswerEvaluation> rows, {
    _is.ColumnSelections<AnswerEvaluationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AnswerEvaluation>(
      rows,
      columns: columns?.call(AnswerEvaluation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AnswerEvaluation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AnswerEvaluation> updateRow(
    _is.DatabaseSession session,
    AnswerEvaluation row, {
    _is.ColumnSelections<AnswerEvaluationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AnswerEvaluation>(
      row,
      columns: columns?.call(AnswerEvaluation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AnswerEvaluation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AnswerEvaluation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AnswerEvaluationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AnswerEvaluation>(
      id,
      columnValues: columnValues(AnswerEvaluation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AnswerEvaluation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AnswerEvaluation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AnswerEvaluationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<AnswerEvaluationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnswerEvaluationTable>? orderBy,
    _is.OrderByListBuilder<AnswerEvaluationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AnswerEvaluation>(
      columnValues: columnValues(AnswerEvaluation.t.updateTable),
      where: where(AnswerEvaluation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AnswerEvaluation.t),
      orderByList: orderByList?.call(AnswerEvaluation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AnswerEvaluation]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AnswerEvaluation>> delete(
    _is.DatabaseSession session,
    List<AnswerEvaluation> rows, {
    _is.OrderByBuilder<AnswerEvaluationTable>? orderBy,
    _is.OrderByListBuilder<AnswerEvaluationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AnswerEvaluation>(
      rows,
      orderBy: orderBy?.call(AnswerEvaluation.t),
      orderByList: orderByList?.call(AnswerEvaluation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AnswerEvaluation].
  Future<AnswerEvaluation> deleteRow(
    _is.DatabaseSession session,
    AnswerEvaluation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AnswerEvaluation>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AnswerEvaluation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AnswerEvaluationTable> where,
    _is.OrderByBuilder<AnswerEvaluationTable>? orderBy,
    _is.OrderByListBuilder<AnswerEvaluationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AnswerEvaluation>(
      where: where(AnswerEvaluation.t),
      orderBy: orderBy?.call(AnswerEvaluation.t),
      orderByList: orderByList?.call(AnswerEvaluation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnswerEvaluationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AnswerEvaluation>(
      where: where?.call(AnswerEvaluation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AnswerEvaluation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AnswerEvaluationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AnswerEvaluation>(
      where: where(AnswerEvaluation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class AnswerEvaluationAttachRowRepository {
  const AnswerEvaluationAttachRowRepository._();

  /// Creates a relation between the given [AnswerEvaluation] and [AuthUser]
  /// by setting the [AnswerEvaluation]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    AnswerEvaluation answerEvaluation,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (answerEvaluation.id == null) {
      throw ArgumentError.notNull('answerEvaluation.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $answerEvaluation = answerEvaluation.copyWith(authUserId: authUser.id);
    await session.db.updateRow<AnswerEvaluation>(
      $answerEvaluation,
      columns: [AnswerEvaluation.t.authUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [AnswerEvaluation] and [InterviewSession]
  /// by setting the [AnswerEvaluation]'s foreign key `interviewId` to refer to the [InterviewSession].
  Future<void> interview(
    _is.DatabaseSession session,
    AnswerEvaluation answerEvaluation,
    _i9n1b78p.InterviewSession interview, {
    _is.Transaction? transaction,
  }) async {
    if (answerEvaluation.id == null) {
      throw ArgumentError.notNull('answerEvaluation.id');
    }
    if (interview.id == null) {
      throw ArgumentError.notNull('interview.id');
    }

    var $answerEvaluation = answerEvaluation.copyWith(
      interviewId: interview.id,
    );
    await session.db.updateRow<AnswerEvaluation>(
      $answerEvaluation,
      columns: [AnswerEvaluation.t.interviewId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [AnswerEvaluation] and [InterviewAnswer]
  /// by setting the [AnswerEvaluation]'s foreign key `answerId` to refer to the [InterviewAnswer].
  Future<void> answer(
    _is.DatabaseSession session,
    AnswerEvaluation answerEvaluation,
    _ix4ig0iz.InterviewAnswer answer, {
    _is.Transaction? transaction,
  }) async {
    if (answerEvaluation.id == null) {
      throw ArgumentError.notNull('answerEvaluation.id');
    }
    if (answer.id == null) {
      throw ArgumentError.notNull('answer.id');
    }

    var $answerEvaluation = answerEvaluation.copyWith(answerId: answer.id);
    await session.db.updateRow<AnswerEvaluation>(
      $answerEvaluation,
      columns: [AnswerEvaluation.t.answerId],
      transaction: transaction,
    );
  }
}

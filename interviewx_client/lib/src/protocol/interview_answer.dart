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
import 'enums/answer_input_mode.dart' as _ibll8m77;
import 'interview_question.dart' as _i8k6iyqo;
import 'interview_session.dart' as _i9n1b78p;

abstract class InterviewAnswer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InterviewAnswer._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.interviewId,
    this.interview,
    required this.questionId,
    this.question,
    required this.text,
    _ibll8m77.AnswerInputMode? inputMode,
    bool? skipped,
    int? timeSpentSeconds,
    DateTime? submittedAt,
  }) : inputMode = inputMode ?? _ibll8m77.AnswerInputMode.text,
       skipped = skipped ?? false,
       timeSpentSeconds = timeSpentSeconds ?? 0,
       submittedAt = submittedAt ?? DateTime.now();

  factory InterviewAnswer({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int interviewId,
    _i9n1b78p.InterviewSession? interview,
    required int questionId,
    _i8k6iyqo.InterviewQuestion? question,
    required String text,
    _ibll8m77.AnswerInputMode? inputMode,
    bool? skipped,
    int? timeSpentSeconds,
    DateTime? submittedAt,
  }) = _InterviewAnswerImpl;

  factory InterviewAnswer.fromJson(Map<String, dynamic> jsonSerialization) {
    return InterviewAnswer(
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
      questionId: jsonSerialization['questionId'] as int,
      question: jsonSerialization['question'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_i8k6iyqo.InterviewQuestion>(
              jsonSerialization['question'],
            ),
      text: jsonSerialization['text'] as String,
      inputMode: jsonSerialization['inputMode'] == null
          ? null
          : _ibll8m77.AnswerInputMode.fromJson(
              (jsonSerialization['inputMode'] as String),
            ),
      skipped: jsonSerialization['skipped'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['skipped']),
      timeSpentSeconds: jsonSerialization['timeSpentSeconds'] as int?,
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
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

  int questionId;

  _i8k6iyqo.InterviewQuestion? question;

  String text;

  _ibll8m77.AnswerInputMode inputMode;

  bool skipped;

  int timeSpentSeconds;

  DateTime submittedAt;

  /// Returns a shallow copy of this [InterviewAnswer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InterviewAnswer copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedInterviewAnswer$authUser(),
    int? interviewId,
    _i9n1b78p.InterviewSession? interview =
        const _UndefinedInterviewAnswer$interview(),
    int? questionId,
    _i8k6iyqo.InterviewQuestion? question =
        const _UndefinedInterviewAnswer$question(),
    String? text,
    _ibll8m77.AnswerInputMode? inputMode,
    bool? skipped,
    int? timeSpentSeconds,
    DateTime? submittedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InterviewAnswer',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'interviewId': interviewId,
      if (interview != null) 'interview': interview?.toJson(),
      'questionId': questionId,
      if (question != null) 'question': question?.toJson(),
      'text': text,
      'inputMode': inputMode.toJson(),
      'skipped': skipped,
      'timeSpentSeconds': timeSpentSeconds,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InterviewAnswer',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'interviewId': interviewId,
      if (interview != null) 'interview': interview?.toJsonForProtocol(),
      'questionId': questionId,
      if (question != null) 'question': question?.toJsonForProtocol(),
      'text': text,
      'inputMode': inputMode.toJson(),
      'skipped': skipped,
      'timeSpentSeconds': timeSpentSeconds,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedInterviewAnswer$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedInterviewAnswer$authUser();
}

class _UndefinedInterviewAnswer$interview extends _isc.UndefinedSentinel
    implements _i9n1b78p.InterviewSession {
  const _UndefinedInterviewAnswer$interview();
}

class _UndefinedInterviewAnswer$question extends _isc.UndefinedSentinel
    implements _i8k6iyqo.InterviewQuestion {
  const _UndefinedInterviewAnswer$question();
}

class _InterviewAnswerImpl extends InterviewAnswer {
  _InterviewAnswerImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int interviewId,
    _i9n1b78p.InterviewSession? interview,
    required int questionId,
    _i8k6iyqo.InterviewQuestion? question,
    required String text,
    _ibll8m77.AnswerInputMode? inputMode,
    bool? skipped,
    int? timeSpentSeconds,
    DateTime? submittedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         interviewId: interviewId,
         interview: interview,
         questionId: questionId,
         question: question,
         text: text,
         inputMode: inputMode,
         skipped: skipped,
         timeSpentSeconds: timeSpentSeconds,
         submittedAt: submittedAt,
       );

  /// Returns a shallow copy of this [InterviewAnswer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InterviewAnswer copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedInterviewAnswer$authUser(),
    int? interviewId,
    _i9n1b78p.InterviewSession? interview =
        const _UndefinedInterviewAnswer$interview(),
    int? questionId,
    _i8k6iyqo.InterviewQuestion? question =
        const _UndefinedInterviewAnswer$question(),
    String? text,
    _ibll8m77.AnswerInputMode? inputMode,
    bool? skipped,
    int? timeSpentSeconds,
    DateTime? submittedAt,
  }) {
    return InterviewAnswer(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      interviewId: interviewId ?? this.interviewId,
      interview: interview is _isc.UndefinedSentinel
          ? this.interview?.copyWith()
          : interview,
      questionId: questionId ?? this.questionId,
      question: question is _isc.UndefinedSentinel
          ? this.question?.copyWith()
          : question,
      text: text ?? this.text,
      inputMode: inputMode ?? this.inputMode,
      skipped: skipped ?? this.skipped,
      timeSpentSeconds: timeSpentSeconds ?? this.timeSpentSeconds,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }
}

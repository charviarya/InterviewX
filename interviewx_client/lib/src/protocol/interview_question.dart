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
import 'enums/question_category.dart' as _i1jwn7ia;
import 'interview_session.dart' as _i9n1b78p;

abstract class InterviewQuestion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InterviewQuestion._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.interviewId,
    this.interview,
    required this.orderIndex,
    required this.text,
    required this.category,
    this.topic,
    this.hint,
    bool? isFollowUp,
    this.parentQuestionId,
    this.bankQuestionId,
    required this.source,
    DateTime? createdAt,
  }) : isFollowUp = isFollowUp ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory InterviewQuestion({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int interviewId,
    _i9n1b78p.InterviewSession? interview,
    required int orderIndex,
    required String text,
    required _i1jwn7ia.QuestionCategory category,
    String? topic,
    String? hint,
    bool? isFollowUp,
    int? parentQuestionId,
    int? bankQuestionId,
    required _ivdjcbga.ContentSource source,
    DateTime? createdAt,
  }) = _InterviewQuestionImpl;

  factory InterviewQuestion.fromJson(Map<String, dynamic> jsonSerialization) {
    return InterviewQuestion(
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
      orderIndex: jsonSerialization['orderIndex'] as int,
      text: jsonSerialization['text'] as String,
      category: _i1jwn7ia.QuestionCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      topic: jsonSerialization['topic'] as String?,
      hint: jsonSerialization['hint'] as String?,
      isFollowUp: jsonSerialization['isFollowUp'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isFollowUp']),
      parentQuestionId: jsonSerialization['parentQuestionId'] as int?,
      bankQuestionId: jsonSerialization['bankQuestionId'] as int?,
      source: _ivdjcbga.ContentSource.fromJson(
        (jsonSerialization['source'] as String),
      ),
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

  int orderIndex;

  String text;

  _i1jwn7ia.QuestionCategory category;

  String? topic;

  String? hint;

  bool isFollowUp;

  int? parentQuestionId;

  int? bankQuestionId;

  _ivdjcbga.ContentSource source;

  DateTime createdAt;

  /// Returns a shallow copy of this [InterviewQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InterviewQuestion copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedInterviewQuestion$authUser(),
    int? interviewId,
    _i9n1b78p.InterviewSession? interview =
        const _UndefinedInterviewQuestion$interview(),
    int? orderIndex,
    String? text,
    _i1jwn7ia.QuestionCategory? category,
    String? topic,
    String? hint,
    bool? isFollowUp,
    int? parentQuestionId,
    int? bankQuestionId,
    _ivdjcbga.ContentSource? source,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InterviewQuestion',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'interviewId': interviewId,
      if (interview != null) 'interview': interview?.toJson(),
      'orderIndex': orderIndex,
      'text': text,
      'category': category.toJson(),
      if (topic != null) 'topic': topic,
      if (hint != null) 'hint': hint,
      'isFollowUp': isFollowUp,
      if (parentQuestionId != null) 'parentQuestionId': parentQuestionId,
      if (bankQuestionId != null) 'bankQuestionId': bankQuestionId,
      'source': source.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InterviewQuestion',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'interviewId': interviewId,
      if (interview != null) 'interview': interview?.toJsonForProtocol(),
      'orderIndex': orderIndex,
      'text': text,
      'category': category.toJson(),
      if (topic != null) 'topic': topic,
      if (hint != null) 'hint': hint,
      'isFollowUp': isFollowUp,
      if (parentQuestionId != null) 'parentQuestionId': parentQuestionId,
      if (bankQuestionId != null) 'bankQuestionId': bankQuestionId,
      'source': source.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedInterviewQuestion$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedInterviewQuestion$authUser();
}

class _UndefinedInterviewQuestion$interview extends _isc.UndefinedSentinel
    implements _i9n1b78p.InterviewSession {
  const _UndefinedInterviewQuestion$interview();
}

class _InterviewQuestionImpl extends InterviewQuestion {
  _InterviewQuestionImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int interviewId,
    _i9n1b78p.InterviewSession? interview,
    required int orderIndex,
    required String text,
    required _i1jwn7ia.QuestionCategory category,
    String? topic,
    String? hint,
    bool? isFollowUp,
    int? parentQuestionId,
    int? bankQuestionId,
    required _ivdjcbga.ContentSource source,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         interviewId: interviewId,
         interview: interview,
         orderIndex: orderIndex,
         text: text,
         category: category,
         topic: topic,
         hint: hint,
         isFollowUp: isFollowUp,
         parentQuestionId: parentQuestionId,
         bankQuestionId: bankQuestionId,
         source: source,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [InterviewQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InterviewQuestion copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedInterviewQuestion$authUser(),
    int? interviewId,
    _i9n1b78p.InterviewSession? interview =
        const _UndefinedInterviewQuestion$interview(),
    int? orderIndex,
    String? text,
    _i1jwn7ia.QuestionCategory? category,
    Object? topic = _Undefined,
    Object? hint = _Undefined,
    bool? isFollowUp,
    Object? parentQuestionId = _Undefined,
    Object? bankQuestionId = _Undefined,
    _ivdjcbga.ContentSource? source,
    DateTime? createdAt,
  }) {
    return InterviewQuestion(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      interviewId: interviewId ?? this.interviewId,
      interview: interview is _isc.UndefinedSentinel
          ? this.interview?.copyWith()
          : interview,
      orderIndex: orderIndex ?? this.orderIndex,
      text: text ?? this.text,
      category: category ?? this.category,
      topic: topic is String? ? topic : this.topic,
      hint: hint is String? ? hint : this.hint,
      isFollowUp: isFollowUp ?? this.isFollowUp,
      parentQuestionId: parentQuestionId is int?
          ? parentQuestionId
          : this.parentQuestionId,
      bankQuestionId: bankQuestionId is int?
          ? bankQuestionId
          : this.bankQuestionId,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

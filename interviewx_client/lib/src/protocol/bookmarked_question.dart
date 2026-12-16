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
import 'question_bank.dart' as _idrwckqi;

abstract class BookmarkedQuestion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BookmarkedQuestion._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.questionId,
    this.question,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory BookmarkedQuestion({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int questionId,
    _idrwckqi.QuestionBank? question,
    DateTime? createdAt,
  }) = _BookmarkedQuestionImpl;

  factory BookmarkedQuestion.fromJson(Map<String, dynamic> jsonSerialization) {
    return BookmarkedQuestion(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      questionId: jsonSerialization['questionId'] as int,
      question: jsonSerialization['question'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_idrwckqi.QuestionBank>(
              jsonSerialization['question'],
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

  int questionId;

  _idrwckqi.QuestionBank? question;

  DateTime createdAt;

  /// Returns a shallow copy of this [BookmarkedQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BookmarkedQuestion copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedBookmarkedQuestion$authUser(),
    int? questionId,
    _idrwckqi.QuestionBank? question =
        const _UndefinedBookmarkedQuestion$question(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BookmarkedQuestion',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'questionId': questionId,
      if (question != null) 'question': question?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BookmarkedQuestion',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'questionId': questionId,
      if (question != null) 'question': question?.toJsonForProtocol(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedBookmarkedQuestion$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedBookmarkedQuestion$authUser();
}

class _UndefinedBookmarkedQuestion$question extends _isc.UndefinedSentinel
    implements _idrwckqi.QuestionBank {
  const _UndefinedBookmarkedQuestion$question();
}

class _BookmarkedQuestionImpl extends BookmarkedQuestion {
  _BookmarkedQuestionImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int questionId,
    _idrwckqi.QuestionBank? question,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         questionId: questionId,
         question: question,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [BookmarkedQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BookmarkedQuestion copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedBookmarkedQuestion$authUser(),
    int? questionId,
    _idrwckqi.QuestionBank? question =
        const _UndefinedBookmarkedQuestion$question(),
    DateTime? createdAt,
  }) {
    return BookmarkedQuestion(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      questionId: questionId ?? this.questionId,
      question: question is _isc.UndefinedSentinel
          ? this.question?.copyWith()
          : question,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

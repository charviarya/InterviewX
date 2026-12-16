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
import 'enums/recommendation_kind.dart' as _in356scn;

abstract class LearningRecommendation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LearningRecommendation._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.kind,
    required this.title,
    required this.body,
    this.topic,
    int? priority,
    required this.source,
    bool? dismissed,
    DateTime? createdAt,
  }) : priority = priority ?? 0,
       dismissed = dismissed ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory LearningRecommendation({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required _in356scn.RecommendationKind kind,
    required String title,
    required String body,
    String? topic,
    int? priority,
    required _ivdjcbga.ContentSource source,
    bool? dismissed,
    DateTime? createdAt,
  }) = _LearningRecommendationImpl;

  factory LearningRecommendation.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return LearningRecommendation(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      kind: _in356scn.RecommendationKind.fromJson(
        (jsonSerialization['kind'] as String),
      ),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      topic: jsonSerialization['topic'] as String?,
      priority: jsonSerialization['priority'] as int?,
      source: _ivdjcbga.ContentSource.fromJson(
        (jsonSerialization['source'] as String),
      ),
      dismissed: jsonSerialization['dismissed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['dismissed']),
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

  _in356scn.RecommendationKind kind;

  String title;

  String body;

  String? topic;

  int priority;

  _ivdjcbga.ContentSource source;

  bool dismissed;

  DateTime createdAt;

  /// Returns a shallow copy of this [LearningRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LearningRecommendation copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser =
        const _UndefinedLearningRecommendation$authUser(),
    _in356scn.RecommendationKind? kind,
    String? title,
    String? body,
    String? topic,
    int? priority,
    _ivdjcbga.ContentSource? source,
    bool? dismissed,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningRecommendation',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'kind': kind.toJson(),
      'title': title,
      'body': body,
      if (topic != null) 'topic': topic,
      'priority': priority,
      'source': source.toJson(),
      'dismissed': dismissed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearningRecommendation',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'kind': kind.toJson(),
      'title': title,
      'body': body,
      if (topic != null) 'topic': topic,
      'priority': priority,
      'source': source.toJson(),
      'dismissed': dismissed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedLearningRecommendation$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedLearningRecommendation$authUser();
}

class _LearningRecommendationImpl extends LearningRecommendation {
  _LearningRecommendationImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required _in356scn.RecommendationKind kind,
    required String title,
    required String body,
    String? topic,
    int? priority,
    required _ivdjcbga.ContentSource source,
    bool? dismissed,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         kind: kind,
         title: title,
         body: body,
         topic: topic,
         priority: priority,
         source: source,
         dismissed: dismissed,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [LearningRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LearningRecommendation copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser =
        const _UndefinedLearningRecommendation$authUser(),
    _in356scn.RecommendationKind? kind,
    String? title,
    String? body,
    Object? topic = _Undefined,
    int? priority,
    _ivdjcbga.ContentSource? source,
    bool? dismissed,
    DateTime? createdAt,
  }) {
    return LearningRecommendation(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      body: body ?? this.body,
      topic: topic is String? ? topic : this.topic,
      priority: priority ?? this.priority,
      source: source ?? this.source,
      dismissed: dismissed ?? this.dismissed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

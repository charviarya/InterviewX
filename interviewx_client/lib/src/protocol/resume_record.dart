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

/// An uploaded resume. The extracted text never leaves the server.
abstract class ResumeRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ResumeRecord._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.fileName,
    required this.mimeType,
    required this.sizeBytes,
    required this.contentHash,
    this.storagePath,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ResumeRecord({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required String contentHash,
    String? storagePath,
    DateTime? createdAt,
  }) = _ResumeRecordImpl;

  factory ResumeRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResumeRecord(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      fileName: jsonSerialization['fileName'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      contentHash: jsonSerialization['contentHash'] as String,
      storagePath: jsonSerialization['storagePath'] as String?,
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

  String fileName;

  String mimeType;

  int sizeBytes;

  String contentHash;

  String? storagePath;

  DateTime createdAt;

  /// Returns a shallow copy of this [ResumeRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ResumeRecord copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedResumeRecord$authUser(),
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    String? contentHash,
    String? storagePath,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResumeRecord',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'contentHash': contentHash,
      if (storagePath != null) 'storagePath': storagePath,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResumeRecord',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'contentHash': contentHash,
      if (storagePath != null) 'storagePath': storagePath,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedResumeRecord$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedResumeRecord$authUser();
}

class _ResumeRecordImpl extends ResumeRecord {
  _ResumeRecordImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required String contentHash,
    String? storagePath,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         fileName: fileName,
         mimeType: mimeType,
         sizeBytes: sizeBytes,
         contentHash: contentHash,
         storagePath: storagePath,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ResumeRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ResumeRecord copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedResumeRecord$authUser(),
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    String? contentHash,
    Object? storagePath = _Undefined,
    DateTime? createdAt,
  }) {
    return ResumeRecord(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      contentHash: contentHash ?? this.contentHash,
      storagePath: storagePath is String? ? storagePath : this.storagePath,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../enums/content_source.dart' as _imhrmm1t;

/// A stored report as an administrator sees it: who, which interview, score
/// and source. The report text and the answers stay private to the owner.
abstract class AdminReportRow
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AdminReportRow._({
    required this.interviewId,
    required this.interviewTitle,
    required this.ownerName,
    required this.ownerEmail,
    required this.overallScore,
    required this.source,
    required this.createdAt,
  });

  factory AdminReportRow({
    required int interviewId,
    required String interviewTitle,
    required String ownerName,
    required String ownerEmail,
    required double overallScore,
    required _imhrmm1t.ContentSource source,
    required DateTime createdAt,
  }) = _AdminReportRowImpl;

  factory AdminReportRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminReportRow(
      interviewId: jsonSerialization['interviewId'] as int,
      interviewTitle: jsonSerialization['interviewTitle'] as String,
      ownerName: jsonSerialization['ownerName'] as String,
      ownerEmail: jsonSerialization['ownerEmail'] as String,
      overallScore: (jsonSerialization['overallScore'] as num).toDouble(),
      source: _imhrmm1t.ContentSource.fromJson(
        (jsonSerialization['source'] as String),
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int interviewId;

  String interviewTitle;

  String ownerName;

  String ownerEmail;

  double overallScore;

  _imhrmm1t.ContentSource source;

  DateTime createdAt;

  /// Returns a shallow copy of this [AdminReportRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminReportRow copyWith({
    int? interviewId,
    String? interviewTitle,
    String? ownerName,
    String? ownerEmail,
    double? overallScore,
    _imhrmm1t.ContentSource? source,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminReportRow',
      'interviewId': interviewId,
      'interviewTitle': interviewTitle,
      'ownerName': ownerName,
      'ownerEmail': ownerEmail,
      'overallScore': overallScore,
      'source': source.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminReportRow',
      'interviewId': interviewId,
      'interviewTitle': interviewTitle,
      'ownerName': ownerName,
      'ownerEmail': ownerEmail,
      'overallScore': overallScore,
      'source': source.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AdminReportRowImpl extends AdminReportRow {
  _AdminReportRowImpl({
    required int interviewId,
    required String interviewTitle,
    required String ownerName,
    required String ownerEmail,
    required double overallScore,
    required _imhrmm1t.ContentSource source,
    required DateTime createdAt,
  }) : super._(
         interviewId: interviewId,
         interviewTitle: interviewTitle,
         ownerName: ownerName,
         ownerEmail: ownerEmail,
         overallScore: overallScore,
         source: source,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AdminReportRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AdminReportRow copyWith({
    int? interviewId,
    String? interviewTitle,
    String? ownerName,
    String? ownerEmail,
    double? overallScore,
    _imhrmm1t.ContentSource? source,
    DateTime? createdAt,
  }) {
    return AdminReportRow(
      interviewId: interviewId ?? this.interviewId,
      interviewTitle: interviewTitle ?? this.interviewTitle,
      ownerName: ownerName ?? this.ownerName,
      ownerEmail: ownerEmail ?? this.ownerEmail,
      overallScore: overallScore ?? this.overallScore,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

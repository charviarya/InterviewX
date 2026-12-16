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

/// One point on a progress chart (an interview, a week or a month).
abstract class ProgressPoint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProgressPoint._({
    required this.label,
    required this.periodStart,
    this.averageScore,
    required this.interviewCount,
    required this.practiceMinutes,
  });

  factory ProgressPoint({
    required String label,
    required DateTime periodStart,
    double? averageScore,
    required int interviewCount,
    required int practiceMinutes,
  }) = _ProgressPointImpl;

  factory ProgressPoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProgressPoint(
      label: jsonSerialization['label'] as String,
      periodStart: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['periodStart'],
      ),
      averageScore: (jsonSerialization['averageScore'] as num?)?.toDouble(),
      interviewCount: jsonSerialization['interviewCount'] as int,
      practiceMinutes: jsonSerialization['practiceMinutes'] as int,
    );
  }

  String label;

  DateTime periodStart;

  double? averageScore;

  int interviewCount;

  int practiceMinutes;

  /// Returns a shallow copy of this [ProgressPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProgressPoint copyWith({
    String? label,
    DateTime? periodStart,
    double? averageScore,
    int? interviewCount,
    int? practiceMinutes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProgressPoint',
      'label': label,
      'periodStart': periodStart.toJson(),
      if (averageScore != null) 'averageScore': averageScore,
      'interviewCount': interviewCount,
      'practiceMinutes': practiceMinutes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProgressPoint',
      'label': label,
      'periodStart': periodStart.toJson(),
      if (averageScore != null) 'averageScore': averageScore,
      'interviewCount': interviewCount,
      'practiceMinutes': practiceMinutes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProgressPointImpl extends ProgressPoint {
  _ProgressPointImpl({
    required String label,
    required DateTime periodStart,
    double? averageScore,
    required int interviewCount,
    required int practiceMinutes,
  }) : super._(
         label: label,
         periodStart: periodStart,
         averageScore: averageScore,
         interviewCount: interviewCount,
         practiceMinutes: practiceMinutes,
       );

  /// Returns a shallow copy of this [ProgressPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProgressPoint copyWith({
    String? label,
    DateTime? periodStart,
    Object? averageScore = _Undefined,
    int? interviewCount,
    int? practiceMinutes,
  }) {
    return ProgressPoint(
      label: label ?? this.label,
      periodStart: periodStart ?? this.periodStart,
      averageScore: averageScore is double? ? averageScore : this.averageScore,
      interviewCount: interviewCount ?? this.interviewCount,
      practiceMinutes: practiceMinutes ?? this.practiceMinutes,
    );
  }
}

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

/// Headline numbers, all computed from the user's own interview records.
abstract class DashboardStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardStats._({
    required this.totalInterviews,
    required this.completedInterviews,
    this.averageScore,
    this.bestScore,
    required this.practiceSeconds,
    required this.questionsAnswered,
  });

  factory DashboardStats({
    required int totalInterviews,
    required int completedInterviews,
    double? averageScore,
    double? bestScore,
    required int practiceSeconds,
    required int questionsAnswered,
  }) = _DashboardStatsImpl;

  factory DashboardStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardStats(
      totalInterviews: jsonSerialization['totalInterviews'] as int,
      completedInterviews: jsonSerialization['completedInterviews'] as int,
      averageScore: (jsonSerialization['averageScore'] as num?)?.toDouble(),
      bestScore: (jsonSerialization['bestScore'] as num?)?.toDouble(),
      practiceSeconds: jsonSerialization['practiceSeconds'] as int,
      questionsAnswered: jsonSerialization['questionsAnswered'] as int,
    );
  }

  int totalInterviews;

  int completedInterviews;

  double? averageScore;

  double? bestScore;

  int practiceSeconds;

  int questionsAnswered;

  /// Returns a shallow copy of this [DashboardStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardStats copyWith({
    int? totalInterviews,
    int? completedInterviews,
    double? averageScore,
    double? bestScore,
    int? practiceSeconds,
    int? questionsAnswered,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardStats',
      'totalInterviews': totalInterviews,
      'completedInterviews': completedInterviews,
      if (averageScore != null) 'averageScore': averageScore,
      if (bestScore != null) 'bestScore': bestScore,
      'practiceSeconds': practiceSeconds,
      'questionsAnswered': questionsAnswered,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardStats',
      'totalInterviews': totalInterviews,
      'completedInterviews': completedInterviews,
      if (averageScore != null) 'averageScore': averageScore,
      if (bestScore != null) 'bestScore': bestScore,
      'practiceSeconds': practiceSeconds,
      'questionsAnswered': questionsAnswered,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DashboardStatsImpl extends DashboardStats {
  _DashboardStatsImpl({
    required int totalInterviews,
    required int completedInterviews,
    double? averageScore,
    double? bestScore,
    required int practiceSeconds,
    required int questionsAnswered,
  }) : super._(
         totalInterviews: totalInterviews,
         completedInterviews: completedInterviews,
         averageScore: averageScore,
         bestScore: bestScore,
         practiceSeconds: practiceSeconds,
         questionsAnswered: questionsAnswered,
       );

  /// Returns a shallow copy of this [DashboardStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardStats copyWith({
    int? totalInterviews,
    int? completedInterviews,
    Object? averageScore = _Undefined,
    Object? bestScore = _Undefined,
    int? practiceSeconds,
    int? questionsAnswered,
  }) {
    return DashboardStats(
      totalInterviews: totalInterviews ?? this.totalInterviews,
      completedInterviews: completedInterviews ?? this.completedInterviews,
      averageScore: averageScore is double? ? averageScore : this.averageScore,
      bestScore: bestScore is double? ? bestScore : this.bestScore,
      practiceSeconds: practiceSeconds ?? this.practiceSeconds,
      questionsAnswered: questionsAnswered ?? this.questionsAnswered,
    );
  }
}

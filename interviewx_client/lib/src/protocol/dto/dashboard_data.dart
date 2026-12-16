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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../dto/activity_item.dart' as _iw5fo09q;
import '../dto/dashboard_stats.dart' as _i8o03qrl;
import '../dto/interview_summary.dart' as _i1mp50u5;
import '../dto/progress_point.dart' as _iuopb7fm;
import '../learning_recommendation.dart' as _ijprqmjz;

abstract class DashboardData
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardData._({
    required this.stats,
    required this.scoreTrend,
    required this.weeklyProgress,
    required this.monthlyProgress,
    required this.recentInterviews,
    required this.recommendations,
    required this.recentActivity,
  });

  factory DashboardData({
    required _i8o03qrl.DashboardStats stats,
    required List<_iuopb7fm.ProgressPoint> scoreTrend,
    required List<_iuopb7fm.ProgressPoint> weeklyProgress,
    required List<_iuopb7fm.ProgressPoint> monthlyProgress,
    required List<_i1mp50u5.InterviewSummary> recentInterviews,
    required List<_ijprqmjz.LearningRecommendation> recommendations,
    required List<_iw5fo09q.ActivityItem> recentActivity,
  }) = _DashboardDataImpl;

  factory DashboardData.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardData(
      stats: _i2oid16p.Protocol().deserialize<_i8o03qrl.DashboardStats>(
        jsonSerialization['stats'],
      ),
      scoreTrend: _i2oid16p.Protocol()
          .deserialize<List<_iuopb7fm.ProgressPoint>>(
            jsonSerialization['scoreTrend'],
          ),
      weeklyProgress: _i2oid16p.Protocol()
          .deserialize<List<_iuopb7fm.ProgressPoint>>(
            jsonSerialization['weeklyProgress'],
          ),
      monthlyProgress: _i2oid16p.Protocol()
          .deserialize<List<_iuopb7fm.ProgressPoint>>(
            jsonSerialization['monthlyProgress'],
          ),
      recentInterviews: _i2oid16p.Protocol()
          .deserialize<List<_i1mp50u5.InterviewSummary>>(
            jsonSerialization['recentInterviews'],
          ),
      recommendations: _i2oid16p.Protocol()
          .deserialize<List<_ijprqmjz.LearningRecommendation>>(
            jsonSerialization['recommendations'],
          ),
      recentActivity: _i2oid16p.Protocol()
          .deserialize<List<_iw5fo09q.ActivityItem>>(
            jsonSerialization['recentActivity'],
          ),
    );
  }

  _i8o03qrl.DashboardStats stats;

  List<_iuopb7fm.ProgressPoint> scoreTrend;

  List<_iuopb7fm.ProgressPoint> weeklyProgress;

  List<_iuopb7fm.ProgressPoint> monthlyProgress;

  List<_i1mp50u5.InterviewSummary> recentInterviews;

  List<_ijprqmjz.LearningRecommendation> recommendations;

  List<_iw5fo09q.ActivityItem> recentActivity;

  /// Returns a shallow copy of this [DashboardData]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardData copyWith({
    _i8o03qrl.DashboardStats? stats,
    List<_iuopb7fm.ProgressPoint>? scoreTrend,
    List<_iuopb7fm.ProgressPoint>? weeklyProgress,
    List<_iuopb7fm.ProgressPoint>? monthlyProgress,
    List<_i1mp50u5.InterviewSummary>? recentInterviews,
    List<_ijprqmjz.LearningRecommendation>? recommendations,
    List<_iw5fo09q.ActivityItem>? recentActivity,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardData',
      'stats': stats.toJson(),
      'scoreTrend': scoreTrend.toJson(valueToJson: (v) => v.toJson()),
      'weeklyProgress': weeklyProgress.toJson(valueToJson: (v) => v.toJson()),
      'monthlyProgress': monthlyProgress.toJson(valueToJson: (v) => v.toJson()),
      'recentInterviews': recentInterviews.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'recommendations': recommendations.toJson(valueToJson: (v) => v.toJson()),
      'recentActivity': recentActivity.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardData',
      'stats': stats.toJsonForProtocol(),
      'scoreTrend': scoreTrend.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'weeklyProgress': weeklyProgress.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'monthlyProgress': monthlyProgress.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentInterviews': recentInterviews.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recommendations': recommendations.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentActivity': recentActivity.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DashboardDataImpl extends DashboardData {
  _DashboardDataImpl({
    required _i8o03qrl.DashboardStats stats,
    required List<_iuopb7fm.ProgressPoint> scoreTrend,
    required List<_iuopb7fm.ProgressPoint> weeklyProgress,
    required List<_iuopb7fm.ProgressPoint> monthlyProgress,
    required List<_i1mp50u5.InterviewSummary> recentInterviews,
    required List<_ijprqmjz.LearningRecommendation> recommendations,
    required List<_iw5fo09q.ActivityItem> recentActivity,
  }) : super._(
         stats: stats,
         scoreTrend: scoreTrend,
         weeklyProgress: weeklyProgress,
         monthlyProgress: monthlyProgress,
         recentInterviews: recentInterviews,
         recommendations: recommendations,
         recentActivity: recentActivity,
       );

  /// Returns a shallow copy of this [DashboardData]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardData copyWith({
    _i8o03qrl.DashboardStats? stats,
    List<_iuopb7fm.ProgressPoint>? scoreTrend,
    List<_iuopb7fm.ProgressPoint>? weeklyProgress,
    List<_iuopb7fm.ProgressPoint>? monthlyProgress,
    List<_i1mp50u5.InterviewSummary>? recentInterviews,
    List<_ijprqmjz.LearningRecommendation>? recommendations,
    List<_iw5fo09q.ActivityItem>? recentActivity,
  }) {
    return DashboardData(
      stats: stats ?? this.stats.copyWith(),
      scoreTrend:
          scoreTrend ?? this.scoreTrend.map((e0) => e0.copyWith()).toList(),
      weeklyProgress:
          weeklyProgress ??
          this.weeklyProgress.map((e0) => e0.copyWith()).toList(),
      monthlyProgress:
          monthlyProgress ??
          this.monthlyProgress.map((e0) => e0.copyWith()).toList(),
      recentInterviews:
          recentInterviews ??
          this.recentInterviews.map((e0) => e0.copyWith()).toList(),
      recommendations:
          recommendations ??
          this.recommendations.map((e0) => e0.copyWith()).toList(),
      recentActivity:
          recentActivity ??
          this.recentActivity.map((e0) => e0.copyWith()).toList(),
    );
  }
}

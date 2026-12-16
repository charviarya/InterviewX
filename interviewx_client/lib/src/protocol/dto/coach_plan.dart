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
import '../dto/question_bank_item.dart' as _i7gyvrpg;
import '../dto/topic_stat.dart' as _i8yf5lhl;
import '../learning_recommendation.dart' as _ijprqmjz;

/// The AI coach's view of the caller: where they are strong and weak, and
/// recommendations. basedOnAnswers is how many evaluated answers this rests on.
abstract class CoachPlan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CoachPlan._({
    required this.basedOnAnswers,
    required this.aiAvailable,
    required this.summary,
    required this.weakTopics,
    required this.strongTopics,
    required this.dimensionAverages,
    required this.recommendations,
    required this.practiceQuestions,
  });

  factory CoachPlan({
    required int basedOnAnswers,
    required bool aiAvailable,
    required String summary,
    required List<_i8yf5lhl.TopicStat> weakTopics,
    required List<_i8yf5lhl.TopicStat> strongTopics,
    required Map<String, double> dimensionAverages,
    required List<_ijprqmjz.LearningRecommendation> recommendations,
    required List<_i7gyvrpg.QuestionBankItem> practiceQuestions,
  }) = _CoachPlanImpl;

  factory CoachPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return CoachPlan(
      basedOnAnswers: jsonSerialization['basedOnAnswers'] as int,
      aiAvailable: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['aiAvailable'],
      ),
      summary: jsonSerialization['summary'] as String,
      weakTopics: _i2oid16p.Protocol().deserialize<List<_i8yf5lhl.TopicStat>>(
        jsonSerialization['weakTopics'],
      ),
      strongTopics: _i2oid16p.Protocol().deserialize<List<_i8yf5lhl.TopicStat>>(
        jsonSerialization['strongTopics'],
      ),
      dimensionAverages: _i2oid16p.Protocol().deserialize<Map<String, double>>(
        jsonSerialization['dimensionAverages'],
      ),
      recommendations: _i2oid16p.Protocol()
          .deserialize<List<_ijprqmjz.LearningRecommendation>>(
            jsonSerialization['recommendations'],
          ),
      practiceQuestions: _i2oid16p.Protocol()
          .deserialize<List<_i7gyvrpg.QuestionBankItem>>(
            jsonSerialization['practiceQuestions'],
          ),
    );
  }

  int basedOnAnswers;

  bool aiAvailable;

  String summary;

  List<_i8yf5lhl.TopicStat> weakTopics;

  List<_i8yf5lhl.TopicStat> strongTopics;

  Map<String, double> dimensionAverages;

  List<_ijprqmjz.LearningRecommendation> recommendations;

  List<_i7gyvrpg.QuestionBankItem> practiceQuestions;

  /// Returns a shallow copy of this [CoachPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CoachPlan copyWith({
    int? basedOnAnswers,
    bool? aiAvailable,
    String? summary,
    List<_i8yf5lhl.TopicStat>? weakTopics,
    List<_i8yf5lhl.TopicStat>? strongTopics,
    Map<String, double>? dimensionAverages,
    List<_ijprqmjz.LearningRecommendation>? recommendations,
    List<_i7gyvrpg.QuestionBankItem>? practiceQuestions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CoachPlan',
      'basedOnAnswers': basedOnAnswers,
      'aiAvailable': aiAvailable,
      'summary': summary,
      'weakTopics': weakTopics.toJson(valueToJson: (v) => v.toJson()),
      'strongTopics': strongTopics.toJson(valueToJson: (v) => v.toJson()),
      'dimensionAverages': dimensionAverages.toJson(),
      'recommendations': recommendations.toJson(valueToJson: (v) => v.toJson()),
      'practiceQuestions': practiceQuestions.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CoachPlan',
      'basedOnAnswers': basedOnAnswers,
      'aiAvailable': aiAvailable,
      'summary': summary,
      'weakTopics': weakTopics.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'strongTopics': strongTopics.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'dimensionAverages': dimensionAverages.toJson(),
      'recommendations': recommendations.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'practiceQuestions': practiceQuestions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CoachPlanImpl extends CoachPlan {
  _CoachPlanImpl({
    required int basedOnAnswers,
    required bool aiAvailable,
    required String summary,
    required List<_i8yf5lhl.TopicStat> weakTopics,
    required List<_i8yf5lhl.TopicStat> strongTopics,
    required Map<String, double> dimensionAverages,
    required List<_ijprqmjz.LearningRecommendation> recommendations,
    required List<_i7gyvrpg.QuestionBankItem> practiceQuestions,
  }) : super._(
         basedOnAnswers: basedOnAnswers,
         aiAvailable: aiAvailable,
         summary: summary,
         weakTopics: weakTopics,
         strongTopics: strongTopics,
         dimensionAverages: dimensionAverages,
         recommendations: recommendations,
         practiceQuestions: practiceQuestions,
       );

  /// Returns a shallow copy of this [CoachPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CoachPlan copyWith({
    int? basedOnAnswers,
    bool? aiAvailable,
    String? summary,
    List<_i8yf5lhl.TopicStat>? weakTopics,
    List<_i8yf5lhl.TopicStat>? strongTopics,
    Map<String, double>? dimensionAverages,
    List<_ijprqmjz.LearningRecommendation>? recommendations,
    List<_i7gyvrpg.QuestionBankItem>? practiceQuestions,
  }) {
    return CoachPlan(
      basedOnAnswers: basedOnAnswers ?? this.basedOnAnswers,
      aiAvailable: aiAvailable ?? this.aiAvailable,
      summary: summary ?? this.summary,
      weakTopics:
          weakTopics ?? this.weakTopics.map((e0) => e0.copyWith()).toList(),
      strongTopics:
          strongTopics ?? this.strongTopics.map((e0) => e0.copyWith()).toList(),
      dimensionAverages:
          dimensionAverages ??
          this.dimensionAverages.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      recommendations:
          recommendations ??
          this.recommendations.map((e0) => e0.copyWith()).toList(),
      practiceQuestions:
          practiceQuestions ??
          this.practiceQuestions.map((e0) => e0.copyWith()).toList(),
    );
  }
}

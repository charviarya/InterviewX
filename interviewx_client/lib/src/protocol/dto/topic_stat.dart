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

/// Average evaluated score for one topic, with how many answers it rests on.
abstract class TopicStat
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TopicStat._({
    required this.topic,
    required this.averageScore,
    required this.answerCount,
  });

  factory TopicStat({
    required String topic,
    required double averageScore,
    required int answerCount,
  }) = _TopicStatImpl;

  factory TopicStat.fromJson(Map<String, dynamic> jsonSerialization) {
    return TopicStat(
      topic: jsonSerialization['topic'] as String,
      averageScore: (jsonSerialization['averageScore'] as num).toDouble(),
      answerCount: jsonSerialization['answerCount'] as int,
    );
  }

  String topic;

  double averageScore;

  int answerCount;

  /// Returns a shallow copy of this [TopicStat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TopicStat copyWith({
    String? topic,
    double? averageScore,
    int? answerCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TopicStat',
      'topic': topic,
      'averageScore': averageScore,
      'answerCount': answerCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TopicStat',
      'topic': topic,
      'averageScore': averageScore,
      'answerCount': answerCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TopicStatImpl extends TopicStat {
  _TopicStatImpl({
    required String topic,
    required double averageScore,
    required int answerCount,
  }) : super._(
         topic: topic,
         averageScore: averageScore,
         answerCount: answerCount,
       );

  /// Returns a shallow copy of this [TopicStat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TopicStat copyWith({
    String? topic,
    double? averageScore,
    int? answerCount,
  }) {
    return TopicStat(
      topic: topic ?? this.topic,
      averageScore: averageScore ?? this.averageScore,
      answerCount: answerCount ?? this.answerCount,
    );
  }
}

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
import '../enums/answer_mode.dart' as _iqifv7fj;
import '../enums/difficulty.dart' as _ih34gqji;
import '../enums/experience_level.dart' as _irkltota;
import '../enums/interview_type.dart' as _i2uyv2vo;

/// Everything the user chooses on the Start Interview page. The server
/// validates every field again; the Flutter form is only a convenience.
abstract class InterviewConfig
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InterviewConfig._({
    required this.jobRole,
    required this.experienceLevel,
    required this.interviewType,
    required this.difficulty,
    required this.durationMinutes,
    required this.questionCount,
    required this.answerMode,
    required this.subjects,
    this.jobDescription,
    bool? useAi,
    required this.followUpsEnabled,
    required this.hintsEnabled,
    required this.timerEnabled,
    required this.readAloudEnabled,
    this.resumeId,
  }) : useAi = useAi ?? true;

  factory InterviewConfig({
    required String jobRole,
    required _irkltota.ExperienceLevel experienceLevel,
    required _i2uyv2vo.InterviewType interviewType,
    required _ih34gqji.Difficulty difficulty,
    required int durationMinutes,
    required int questionCount,
    required _iqifv7fj.AnswerMode answerMode,
    required List<String> subjects,
    String? jobDescription,
    bool? useAi,
    required bool followUpsEnabled,
    required bool hintsEnabled,
    required bool timerEnabled,
    required bool readAloudEnabled,
    int? resumeId,
  }) = _InterviewConfigImpl;

  factory InterviewConfig.fromJson(Map<String, dynamic> jsonSerialization) {
    return InterviewConfig(
      jobRole: jsonSerialization['jobRole'] as String,
      experienceLevel: _irkltota.ExperienceLevel.fromJson(
        (jsonSerialization['experienceLevel'] as String),
      ),
      interviewType: _i2uyv2vo.InterviewType.fromJson(
        (jsonSerialization['interviewType'] as String),
      ),
      difficulty: _ih34gqji.Difficulty.fromJson(
        (jsonSerialization['difficulty'] as String),
      ),
      durationMinutes: jsonSerialization['durationMinutes'] as int,
      questionCount: jsonSerialization['questionCount'] as int,
      answerMode: _iqifv7fj.AnswerMode.fromJson(
        (jsonSerialization['answerMode'] as String),
      ),
      subjects: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['subjects'],
      ),
      jobDescription: jsonSerialization['jobDescription'] as String?,
      useAi: jsonSerialization['useAi'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['useAi']),
      followUpsEnabled: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['followUpsEnabled'],
      ),
      hintsEnabled: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hintsEnabled'],
      ),
      timerEnabled: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['timerEnabled'],
      ),
      readAloudEnabled: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['readAloudEnabled'],
      ),
      resumeId: jsonSerialization['resumeId'] as int?,
    );
  }

  String jobRole;

  _irkltota.ExperienceLevel experienceLevel;

  _i2uyv2vo.InterviewType interviewType;

  _ih34gqji.Difficulty difficulty;

  int durationMinutes;

  int questionCount;

  _iqifv7fj.AnswerMode answerMode;

  List<String> subjects;

  String? jobDescription;

  bool useAi;

  bool followUpsEnabled;

  bool hintsEnabled;

  bool timerEnabled;

  bool readAloudEnabled;

  /// One of the caller's own resumes, to draw questions from. Optional.
  int? resumeId;

  /// Returns a shallow copy of this [InterviewConfig]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InterviewConfig copyWith({
    String? jobRole,
    _irkltota.ExperienceLevel? experienceLevel,
    _i2uyv2vo.InterviewType? interviewType,
    _ih34gqji.Difficulty? difficulty,
    int? durationMinutes,
    int? questionCount,
    _iqifv7fj.AnswerMode? answerMode,
    List<String>? subjects,
    String? jobDescription,
    bool? useAi,
    bool? followUpsEnabled,
    bool? hintsEnabled,
    bool? timerEnabled,
    bool? readAloudEnabled,
    int? resumeId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InterviewConfig',
      'jobRole': jobRole,
      'experienceLevel': experienceLevel.toJson(),
      'interviewType': interviewType.toJson(),
      'difficulty': difficulty.toJson(),
      'durationMinutes': durationMinutes,
      'questionCount': questionCount,
      'answerMode': answerMode.toJson(),
      'subjects': subjects.toJson(),
      if (jobDescription != null) 'jobDescription': jobDescription,
      'useAi': useAi,
      'followUpsEnabled': followUpsEnabled,
      'hintsEnabled': hintsEnabled,
      'timerEnabled': timerEnabled,
      'readAloudEnabled': readAloudEnabled,
      if (resumeId != null) 'resumeId': resumeId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InterviewConfig',
      'jobRole': jobRole,
      'experienceLevel': experienceLevel.toJson(),
      'interviewType': interviewType.toJson(),
      'difficulty': difficulty.toJson(),
      'durationMinutes': durationMinutes,
      'questionCount': questionCount,
      'answerMode': answerMode.toJson(),
      'subjects': subjects.toJson(),
      if (jobDescription != null) 'jobDescription': jobDescription,
      'useAi': useAi,
      'followUpsEnabled': followUpsEnabled,
      'hintsEnabled': hintsEnabled,
      'timerEnabled': timerEnabled,
      'readAloudEnabled': readAloudEnabled,
      if (resumeId != null) 'resumeId': resumeId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InterviewConfigImpl extends InterviewConfig {
  _InterviewConfigImpl({
    required String jobRole,
    required _irkltota.ExperienceLevel experienceLevel,
    required _i2uyv2vo.InterviewType interviewType,
    required _ih34gqji.Difficulty difficulty,
    required int durationMinutes,
    required int questionCount,
    required _iqifv7fj.AnswerMode answerMode,
    required List<String> subjects,
    String? jobDescription,
    bool? useAi,
    required bool followUpsEnabled,
    required bool hintsEnabled,
    required bool timerEnabled,
    required bool readAloudEnabled,
    int? resumeId,
  }) : super._(
         jobRole: jobRole,
         experienceLevel: experienceLevel,
         interviewType: interviewType,
         difficulty: difficulty,
         durationMinutes: durationMinutes,
         questionCount: questionCount,
         answerMode: answerMode,
         subjects: subjects,
         jobDescription: jobDescription,
         useAi: useAi,
         followUpsEnabled: followUpsEnabled,
         hintsEnabled: hintsEnabled,
         timerEnabled: timerEnabled,
         readAloudEnabled: readAloudEnabled,
         resumeId: resumeId,
       );

  /// Returns a shallow copy of this [InterviewConfig]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InterviewConfig copyWith({
    String? jobRole,
    _irkltota.ExperienceLevel? experienceLevel,
    _i2uyv2vo.InterviewType? interviewType,
    _ih34gqji.Difficulty? difficulty,
    int? durationMinutes,
    int? questionCount,
    _iqifv7fj.AnswerMode? answerMode,
    List<String>? subjects,
    Object? jobDescription = _Undefined,
    bool? useAi,
    bool? followUpsEnabled,
    bool? hintsEnabled,
    bool? timerEnabled,
    bool? readAloudEnabled,
    Object? resumeId = _Undefined,
  }) {
    return InterviewConfig(
      jobRole: jobRole ?? this.jobRole,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      interviewType: interviewType ?? this.interviewType,
      difficulty: difficulty ?? this.difficulty,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      questionCount: questionCount ?? this.questionCount,
      answerMode: answerMode ?? this.answerMode,
      subjects: subjects ?? this.subjects.map((e0) => e0).toList(),
      jobDescription: jobDescription is String?
          ? jobDescription
          : this.jobDescription,
      useAi: useAi ?? this.useAi,
      followUpsEnabled: followUpsEnabled ?? this.followUpsEnabled,
      hintsEnabled: hintsEnabled ?? this.hintsEnabled,
      timerEnabled: timerEnabled ?? this.timerEnabled,
      readAloudEnabled: readAloudEnabled ?? this.readAloudEnabled,
      resumeId: resumeId is int? ? resumeId : this.resumeId,
    );
  }
}

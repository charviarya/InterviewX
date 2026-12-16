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
import 'package:serverpod/serverpod.dart' as _is;
import '../enums/theme_preference.dart' as _i65cq9zc;

abstract class SettingsUpdateRequest
    implements _is.SerializableModel, _is.ProtocolSerialization {
  SettingsUpdateRequest._({
    required this.themeMode,
    required this.notifyInterviewComplete,
    required this.notifyDailyReminder,
    required this.notifyWeeklySummary,
    required this.notifyRecommendations,
    required this.defaultDurationMinutes,
    required this.preferredLanguage,
    required this.allowAiProcessing,
  });

  factory SettingsUpdateRequest({
    required _i65cq9zc.ThemePreference themeMode,
    required bool notifyInterviewComplete,
    required bool notifyDailyReminder,
    required bool notifyWeeklySummary,
    required bool notifyRecommendations,
    required int defaultDurationMinutes,
    required String preferredLanguage,
    required bool allowAiProcessing,
  }) = _SettingsUpdateRequestImpl;

  factory SettingsUpdateRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SettingsUpdateRequest(
      themeMode: _i65cq9zc.ThemePreference.fromJson(
        (jsonSerialization['themeMode'] as String),
      ),
      notifyInterviewComplete: _is.BoolJsonExtension.fromJson(
        jsonSerialization['notifyInterviewComplete'],
      ),
      notifyDailyReminder: _is.BoolJsonExtension.fromJson(
        jsonSerialization['notifyDailyReminder'],
      ),
      notifyWeeklySummary: _is.BoolJsonExtension.fromJson(
        jsonSerialization['notifyWeeklySummary'],
      ),
      notifyRecommendations: _is.BoolJsonExtension.fromJson(
        jsonSerialization['notifyRecommendations'],
      ),
      defaultDurationMinutes:
          jsonSerialization['defaultDurationMinutes'] as int,
      preferredLanguage: jsonSerialization['preferredLanguage'] as String,
      allowAiProcessing: _is.BoolJsonExtension.fromJson(
        jsonSerialization['allowAiProcessing'],
      ),
    );
  }

  _i65cq9zc.ThemePreference themeMode;

  bool notifyInterviewComplete;

  bool notifyDailyReminder;

  bool notifyWeeklySummary;

  bool notifyRecommendations;

  int defaultDurationMinutes;

  String preferredLanguage;

  bool allowAiProcessing;

  /// Returns a shallow copy of this [SettingsUpdateRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SettingsUpdateRequest copyWith({
    _i65cq9zc.ThemePreference? themeMode,
    bool? notifyInterviewComplete,
    bool? notifyDailyReminder,
    bool? notifyWeeklySummary,
    bool? notifyRecommendations,
    int? defaultDurationMinutes,
    String? preferredLanguage,
    bool? allowAiProcessing,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SettingsUpdateRequest',
      'themeMode': themeMode.toJson(),
      'notifyInterviewComplete': notifyInterviewComplete,
      'notifyDailyReminder': notifyDailyReminder,
      'notifyWeeklySummary': notifyWeeklySummary,
      'notifyRecommendations': notifyRecommendations,
      'defaultDurationMinutes': defaultDurationMinutes,
      'preferredLanguage': preferredLanguage,
      'allowAiProcessing': allowAiProcessing,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SettingsUpdateRequest',
      'themeMode': themeMode.toJson(),
      'notifyInterviewComplete': notifyInterviewComplete,
      'notifyDailyReminder': notifyDailyReminder,
      'notifyWeeklySummary': notifyWeeklySummary,
      'notifyRecommendations': notifyRecommendations,
      'defaultDurationMinutes': defaultDurationMinutes,
      'preferredLanguage': preferredLanguage,
      'allowAiProcessing': allowAiProcessing,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _SettingsUpdateRequestImpl extends SettingsUpdateRequest {
  _SettingsUpdateRequestImpl({
    required _i65cq9zc.ThemePreference themeMode,
    required bool notifyInterviewComplete,
    required bool notifyDailyReminder,
    required bool notifyWeeklySummary,
    required bool notifyRecommendations,
    required int defaultDurationMinutes,
    required String preferredLanguage,
    required bool allowAiProcessing,
  }) : super._(
         themeMode: themeMode,
         notifyInterviewComplete: notifyInterviewComplete,
         notifyDailyReminder: notifyDailyReminder,
         notifyWeeklySummary: notifyWeeklySummary,
         notifyRecommendations: notifyRecommendations,
         defaultDurationMinutes: defaultDurationMinutes,
         preferredLanguage: preferredLanguage,
         allowAiProcessing: allowAiProcessing,
       );

  /// Returns a shallow copy of this [SettingsUpdateRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SettingsUpdateRequest copyWith({
    _i65cq9zc.ThemePreference? themeMode,
    bool? notifyInterviewComplete,
    bool? notifyDailyReminder,
    bool? notifyWeeklySummary,
    bool? notifyRecommendations,
    int? defaultDurationMinutes,
    String? preferredLanguage,
    bool? allowAiProcessing,
  }) {
    return SettingsUpdateRequest(
      themeMode: themeMode ?? this.themeMode,
      notifyInterviewComplete:
          notifyInterviewComplete ?? this.notifyInterviewComplete,
      notifyDailyReminder: notifyDailyReminder ?? this.notifyDailyReminder,
      notifyWeeklySummary: notifyWeeklySummary ?? this.notifyWeeklySummary,
      notifyRecommendations:
          notifyRecommendations ?? this.notifyRecommendations,
      defaultDurationMinutes:
          defaultDurationMinutes ?? this.defaultDurationMinutes,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      allowAiProcessing: allowAiProcessing ?? this.allowAiProcessing,
    );
  }
}

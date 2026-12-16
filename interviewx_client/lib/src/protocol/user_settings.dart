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
import 'enums/theme_preference.dart' as _ilc1srru;

abstract class UserSettings
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserSettings._({
    this.id,
    required this.authUserId,
    this.authUser,
    _ilc1srru.ThemePreference? themeMode,
    bool? notifyInterviewComplete,
    bool? notifyDailyReminder,
    bool? notifyWeeklySummary,
    bool? notifyRecommendations,
    int? defaultDurationMinutes,
    String? preferredLanguage,
    bool? allowAiProcessing,
    DateTime? updatedAt,
  }) : themeMode = themeMode ?? _ilc1srru.ThemePreference.system,
       notifyInterviewComplete = notifyInterviewComplete ?? true,
       notifyDailyReminder = notifyDailyReminder ?? true,
       notifyWeeklySummary = notifyWeeklySummary ?? true,
       notifyRecommendations = notifyRecommendations ?? true,
       defaultDurationMinutes = defaultDurationMinutes ?? 20,
       preferredLanguage = preferredLanguage ?? 'en',
       allowAiProcessing = allowAiProcessing ?? true,
       updatedAt = updatedAt ?? DateTime.now();

  factory UserSettings({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    _ilc1srru.ThemePreference? themeMode,
    bool? notifyInterviewComplete,
    bool? notifyDailyReminder,
    bool? notifyWeeklySummary,
    bool? notifyRecommendations,
    int? defaultDurationMinutes,
    String? preferredLanguage,
    bool? allowAiProcessing,
    DateTime? updatedAt,
  }) = _UserSettingsImpl;

  factory UserSettings.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserSettings(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      themeMode: jsonSerialization['themeMode'] == null
          ? null
          : _ilc1srru.ThemePreference.fromJson(
              (jsonSerialization['themeMode'] as String),
            ),
      notifyInterviewComplete:
          jsonSerialization['notifyInterviewComplete'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['notifyInterviewComplete'],
            ),
      notifyDailyReminder: jsonSerialization['notifyDailyReminder'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['notifyDailyReminder'],
            ),
      notifyWeeklySummary: jsonSerialization['notifyWeeklySummary'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['notifyWeeklySummary'],
            ),
      notifyRecommendations: jsonSerialization['notifyRecommendations'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['notifyRecommendations'],
            ),
      defaultDurationMinutes:
          jsonSerialization['defaultDurationMinutes'] as int?,
      preferredLanguage: jsonSerialization['preferredLanguage'] as String?,
      allowAiProcessing: jsonSerialization['allowAiProcessing'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['allowAiProcessing'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  _ilc1srru.ThemePreference themeMode;

  bool notifyInterviewComplete;

  bool notifyDailyReminder;

  bool notifyWeeklySummary;

  bool notifyRecommendations;

  int defaultDurationMinutes;

  String preferredLanguage;

  bool allowAiProcessing;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserSettings]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserSettings copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedUserSettings$authUser(),
    _ilc1srru.ThemePreference? themeMode,
    bool? notifyInterviewComplete,
    bool? notifyDailyReminder,
    bool? notifyWeeklySummary,
    bool? notifyRecommendations,
    int? defaultDurationMinutes,
    String? preferredLanguage,
    bool? allowAiProcessing,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserSettings',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'themeMode': themeMode.toJson(),
      'notifyInterviewComplete': notifyInterviewComplete,
      'notifyDailyReminder': notifyDailyReminder,
      'notifyWeeklySummary': notifyWeeklySummary,
      'notifyRecommendations': notifyRecommendations,
      'defaultDurationMinutes': defaultDurationMinutes,
      'preferredLanguage': preferredLanguage,
      'allowAiProcessing': allowAiProcessing,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserSettings',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'themeMode': themeMode.toJson(),
      'notifyInterviewComplete': notifyInterviewComplete,
      'notifyDailyReminder': notifyDailyReminder,
      'notifyWeeklySummary': notifyWeeklySummary,
      'notifyRecommendations': notifyRecommendations,
      'defaultDurationMinutes': defaultDurationMinutes,
      'preferredLanguage': preferredLanguage,
      'allowAiProcessing': allowAiProcessing,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedUserSettings$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedUserSettings$authUser();
}

class _UserSettingsImpl extends UserSettings {
  _UserSettingsImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    _ilc1srru.ThemePreference? themeMode,
    bool? notifyInterviewComplete,
    bool? notifyDailyReminder,
    bool? notifyWeeklySummary,
    bool? notifyRecommendations,
    int? defaultDurationMinutes,
    String? preferredLanguage,
    bool? allowAiProcessing,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         themeMode: themeMode,
         notifyInterviewComplete: notifyInterviewComplete,
         notifyDailyReminder: notifyDailyReminder,
         notifyWeeklySummary: notifyWeeklySummary,
         notifyRecommendations: notifyRecommendations,
         defaultDurationMinutes: defaultDurationMinutes,
         preferredLanguage: preferredLanguage,
         allowAiProcessing: allowAiProcessing,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserSettings]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserSettings copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedUserSettings$authUser(),
    _ilc1srru.ThemePreference? themeMode,
    bool? notifyInterviewComplete,
    bool? notifyDailyReminder,
    bool? notifyWeeklySummary,
    bool? notifyRecommendations,
    int? defaultDurationMinutes,
    String? preferredLanguage,
    bool? allowAiProcessing,
    DateTime? updatedAt,
  }) {
    return UserSettings(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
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
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

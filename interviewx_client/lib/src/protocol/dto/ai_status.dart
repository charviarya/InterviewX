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

/// What a signed-in user may know about the AI integration: whether it is
/// switched on and where requests go. Never contains keys or limits.
abstract class AiStatus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AiStatus._({
    required this.configured,
    this.providerHost,
    this.model,
    required this.message,
  });

  factory AiStatus({
    required bool configured,
    String? providerHost,
    String? model,
    required String message,
  }) = _AiStatusImpl;

  factory AiStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return AiStatus(
      configured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['configured'],
      ),
      providerHost: jsonSerialization['providerHost'] as String?,
      model: jsonSerialization['model'] as String?,
      message: jsonSerialization['message'] as String,
    );
  }

  bool configured;

  String? providerHost;

  String? model;

  String message;

  /// Returns a shallow copy of this [AiStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AiStatus copyWith({
    bool? configured,
    String? providerHost,
    String? model,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AiStatus',
      'configured': configured,
      if (providerHost != null) 'providerHost': providerHost,
      if (model != null) 'model': model,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AiStatus',
      'configured': configured,
      if (providerHost != null) 'providerHost': providerHost,
      if (model != null) 'model': model,
      'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AiStatusImpl extends AiStatus {
  _AiStatusImpl({
    required bool configured,
    String? providerHost,
    String? model,
    required String message,
  }) : super._(
         configured: configured,
         providerHost: providerHost,
         model: model,
         message: message,
       );

  /// Returns a shallow copy of this [AiStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AiStatus copyWith({
    bool? configured,
    Object? providerHost = _Undefined,
    Object? model = _Undefined,
    String? message,
  }) {
    return AiStatus(
      configured: configured ?? this.configured,
      providerHost: providerHost is String? ? providerHost : this.providerHost,
      model: model is String? ? model : this.model,
      message: message ?? this.message,
    );
  }
}

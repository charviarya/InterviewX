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

/// Whether code can really be run on this server, and where it is sent.
/// Never contains keys or limits.
abstract class CodingStatus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CodingStatus._({
    required this.executionAvailable,
    this.providerHost,
    required this.languages,
    required this.message,
  });

  factory CodingStatus({
    required bool executionAvailable,
    String? providerHost,
    required List<String> languages,
    required String message,
  }) = _CodingStatusImpl;

  factory CodingStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return CodingStatus(
      executionAvailable: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['executionAvailable'],
      ),
      providerHost: jsonSerialization['providerHost'] as String?,
      languages: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['languages'],
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  /// True when a sandboxed execution provider is configured.
  bool executionAvailable;

  String? providerHost;

  /// Languages the provider can run (empty when execution is not available).
  List<String> languages;

  String message;

  /// Returns a shallow copy of this [CodingStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CodingStatus copyWith({
    bool? executionAvailable,
    String? providerHost,
    List<String>? languages,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CodingStatus',
      'executionAvailable': executionAvailable,
      if (providerHost != null) 'providerHost': providerHost,
      'languages': languages.toJson(),
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CodingStatus',
      'executionAvailable': executionAvailable,
      if (providerHost != null) 'providerHost': providerHost,
      'languages': languages.toJson(),
      'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CodingStatusImpl extends CodingStatus {
  _CodingStatusImpl({
    required bool executionAvailable,
    String? providerHost,
    required List<String> languages,
    required String message,
  }) : super._(
         executionAvailable: executionAvailable,
         providerHost: providerHost,
         languages: languages,
         message: message,
       );

  /// Returns a shallow copy of this [CodingStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CodingStatus copyWith({
    bool? executionAvailable,
    Object? providerHost = _Undefined,
    List<String>? languages,
    String? message,
  }) {
    return CodingStatus(
      executionAvailable: executionAvailable ?? this.executionAvailable,
      providerHost: providerHost is String? ? providerHost : this.providerHost,
      languages: languages ?? this.languages.map((e0) => e0).toList(),
      message: message ?? this.message,
    );
  }
}

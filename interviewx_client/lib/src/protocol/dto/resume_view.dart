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
import '../resume_analysis.dart' as _i9u5w0i6;
import '../resume_record.dart' as _itsmrl25;

/// A resume with its latest analysis. The extracted text stays on the server.
abstract class ResumeView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ResumeView._({
    required this.resume,
    this.analysis,
    required this.aiAvailable,
    this.aiUnavailableReason,
  });

  factory ResumeView({
    required _itsmrl25.ResumeRecord resume,
    _i9u5w0i6.ResumeAnalysis? analysis,
    required bool aiAvailable,
    String? aiUnavailableReason,
  }) = _ResumeViewImpl;

  factory ResumeView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResumeView(
      resume: _i2oid16p.Protocol().deserialize<_itsmrl25.ResumeRecord>(
        jsonSerialization['resume'],
      ),
      analysis: jsonSerialization['analysis'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_i9u5w0i6.ResumeAnalysis>(
              jsonSerialization['analysis'],
            ),
      aiAvailable: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['aiAvailable'],
      ),
      aiUnavailableReason: jsonSerialization['aiUnavailableReason'] as String?,
    );
  }

  _itsmrl25.ResumeRecord resume;

  _i9u5w0i6.ResumeAnalysis? analysis;

  /// True when AI analysis can be run now (a provider is set up and the user allows it).
  bool aiAvailable;

  /// Why AI analysis is not available, when it is not.
  String? aiUnavailableReason;

  /// Returns a shallow copy of this [ResumeView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ResumeView copyWith({
    _itsmrl25.ResumeRecord? resume,
    _i9u5w0i6.ResumeAnalysis? analysis = const _UndefinedResumeView$analysis(),
    bool? aiAvailable,
    String? aiUnavailableReason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResumeView',
      'resume': resume.toJson(),
      if (analysis != null) 'analysis': analysis?.toJson(),
      'aiAvailable': aiAvailable,
      if (aiUnavailableReason != null)
        'aiUnavailableReason': aiUnavailableReason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResumeView',
      'resume': resume.toJsonForProtocol(),
      if (analysis != null) 'analysis': analysis?.toJsonForProtocol(),
      'aiAvailable': aiAvailable,
      if (aiUnavailableReason != null)
        'aiUnavailableReason': aiUnavailableReason,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedResumeView$analysis extends _isc.UndefinedSentinel
    implements _i9u5w0i6.ResumeAnalysis {
  const _UndefinedResumeView$analysis();
}

class _ResumeViewImpl extends ResumeView {
  _ResumeViewImpl({
    required _itsmrl25.ResumeRecord resume,
    _i9u5w0i6.ResumeAnalysis? analysis,
    required bool aiAvailable,
    String? aiUnavailableReason,
  }) : super._(
         resume: resume,
         analysis: analysis,
         aiAvailable: aiAvailable,
         aiUnavailableReason: aiUnavailableReason,
       );

  /// Returns a shallow copy of this [ResumeView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ResumeView copyWith({
    _itsmrl25.ResumeRecord? resume,
    _i9u5w0i6.ResumeAnalysis? analysis = const _UndefinedResumeView$analysis(),
    bool? aiAvailable,
    Object? aiUnavailableReason = _Undefined,
  }) {
    return ResumeView(
      resume: resume ?? this.resume.copyWith(),
      analysis: analysis is _isc.UndefinedSentinel
          ? this.analysis?.copyWith()
          : analysis,
      aiAvailable: aiAvailable ?? this.aiAvailable,
      aiUnavailableReason: aiUnavailableReason is String?
          ? aiUnavailableReason
          : this.aiUnavailableReason,
    );
  }
}

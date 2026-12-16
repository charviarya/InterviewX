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
import '../dto/coding_case_result.dart' as _ibnh1940;
import '../enums/execution_mode.dart' as _iwsjd91z;
import '../enums/submission_status.dart' as _ikv3vevs;

/// The outcome of running or submitting code.
abstract class CodingRunResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CodingRunResult._({
    required this.status,
    required this.mode,
    required this.passed,
    required this.total,
    this.runtimeMs,
    required this.cases,
    required this.message,
    this.compileOutput,
    this.providerHost,
    this.submissionId,
  });

  factory CodingRunResult({
    required _ikv3vevs.SubmissionStatus status,
    required _iwsjd91z.ExecutionMode mode,
    required int passed,
    required int total,
    int? runtimeMs,
    required List<_ibnh1940.CodingCaseResult> cases,
    required String message,
    String? compileOutput,
    String? providerHost,
    int? submissionId,
  }) = _CodingRunResultImpl;

  factory CodingRunResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return CodingRunResult(
      status: _ikv3vevs.SubmissionStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      mode: _iwsjd91z.ExecutionMode.fromJson(
        (jsonSerialization['mode'] as String),
      ),
      passed: jsonSerialization['passed'] as int,
      total: jsonSerialization['total'] as int,
      runtimeMs: jsonSerialization['runtimeMs'] as int?,
      cases: _i2oid16p.Protocol().deserialize<List<_ibnh1940.CodingCaseResult>>(
        jsonSerialization['cases'],
      ),
      message: jsonSerialization['message'] as String,
      compileOutput: jsonSerialization['compileOutput'] as String?,
      providerHost: jsonSerialization['providerHost'] as String?,
      submissionId: jsonSerialization['submissionId'] as int?,
    );
  }

  _ikv3vevs.SubmissionStatus status;

  _iwsjd91z.ExecutionMode mode;

  int passed;

  int total;

  int? runtimeMs;

  List<_ibnh1940.CodingCaseResult> cases;

  /// Plain-language summary of what happened.
  String message;

  /// Compiler messages when the code did not compile.
  String? compileOutput;

  /// Host of the execution provider that ran the code (null in practice-only mode).
  String? providerHost;

  /// Set when a submission was stored; null for a plain run.
  int? submissionId;

  /// Returns a shallow copy of this [CodingRunResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CodingRunResult copyWith({
    _ikv3vevs.SubmissionStatus? status,
    _iwsjd91z.ExecutionMode? mode,
    int? passed,
    int? total,
    int? runtimeMs,
    List<_ibnh1940.CodingCaseResult>? cases,
    String? message,
    String? compileOutput,
    String? providerHost,
    int? submissionId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CodingRunResult',
      'status': status.toJson(),
      'mode': mode.toJson(),
      'passed': passed,
      'total': total,
      if (runtimeMs != null) 'runtimeMs': runtimeMs,
      'cases': cases.toJson(valueToJson: (v) => v.toJson()),
      'message': message,
      if (compileOutput != null) 'compileOutput': compileOutput,
      if (providerHost != null) 'providerHost': providerHost,
      if (submissionId != null) 'submissionId': submissionId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CodingRunResult',
      'status': status.toJson(),
      'mode': mode.toJson(),
      'passed': passed,
      'total': total,
      if (runtimeMs != null) 'runtimeMs': runtimeMs,
      'cases': cases.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'message': message,
      if (compileOutput != null) 'compileOutput': compileOutput,
      if (providerHost != null) 'providerHost': providerHost,
      if (submissionId != null) 'submissionId': submissionId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CodingRunResultImpl extends CodingRunResult {
  _CodingRunResultImpl({
    required _ikv3vevs.SubmissionStatus status,
    required _iwsjd91z.ExecutionMode mode,
    required int passed,
    required int total,
    int? runtimeMs,
    required List<_ibnh1940.CodingCaseResult> cases,
    required String message,
    String? compileOutput,
    String? providerHost,
    int? submissionId,
  }) : super._(
         status: status,
         mode: mode,
         passed: passed,
         total: total,
         runtimeMs: runtimeMs,
         cases: cases,
         message: message,
         compileOutput: compileOutput,
         providerHost: providerHost,
         submissionId: submissionId,
       );

  /// Returns a shallow copy of this [CodingRunResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CodingRunResult copyWith({
    _ikv3vevs.SubmissionStatus? status,
    _iwsjd91z.ExecutionMode? mode,
    int? passed,
    int? total,
    Object? runtimeMs = _Undefined,
    List<_ibnh1940.CodingCaseResult>? cases,
    String? message,
    Object? compileOutput = _Undefined,
    Object? providerHost = _Undefined,
    Object? submissionId = _Undefined,
  }) {
    return CodingRunResult(
      status: status ?? this.status,
      mode: mode ?? this.mode,
      passed: passed ?? this.passed,
      total: total ?? this.total,
      runtimeMs: runtimeMs is int? ? runtimeMs : this.runtimeMs,
      cases: cases ?? this.cases.map((e0) => e0.copyWith()).toList(),
      message: message ?? this.message,
      compileOutput: compileOutput is String?
          ? compileOutput
          : this.compileOutput,
      providerHost: providerHost is String? ? providerHost : this.providerHost,
      submissionId: submissionId is int? ? submissionId : this.submissionId,
    );
  }
}

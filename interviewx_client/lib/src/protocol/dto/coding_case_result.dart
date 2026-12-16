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

/// Result of one test case. For hidden cases only the verdict and time are
/// filled in, never the input, expected output or program output.
abstract class CodingCaseResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CodingCaseResult._({
    required this.index,
    required this.isHidden,
    required this.passed,
    required this.verdict,
    this.input,
    this.expectedOutput,
    this.actualOutput,
    this.error,
    this.timeMs,
  });

  factory CodingCaseResult({
    required int index,
    required bool isHidden,
    required bool passed,
    required String verdict,
    String? input,
    String? expectedOutput,
    String? actualOutput,
    String? error,
    int? timeMs,
  }) = _CodingCaseResultImpl;

  factory CodingCaseResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return CodingCaseResult(
      index: jsonSerialization['index'] as int,
      isHidden: _isc.BoolJsonExtension.fromJson(jsonSerialization['isHidden']),
      passed: _isc.BoolJsonExtension.fromJson(jsonSerialization['passed']),
      verdict: jsonSerialization['verdict'] as String,
      input: jsonSerialization['input'] as String?,
      expectedOutput: jsonSerialization['expectedOutput'] as String?,
      actualOutput: jsonSerialization['actualOutput'] as String?,
      error: jsonSerialization['error'] as String?,
      timeMs: jsonSerialization['timeMs'] as int?,
    );
  }

  int index;

  bool isHidden;

  bool passed;

  /// passed, wrongAnswer, runtimeError, timeLimit, memoryLimit, compileError
  String verdict;

  String? input;

  String? expectedOutput;

  String? actualOutput;

  String? error;

  int? timeMs;

  /// Returns a shallow copy of this [CodingCaseResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CodingCaseResult copyWith({
    int? index,
    bool? isHidden,
    bool? passed,
    String? verdict,
    String? input,
    String? expectedOutput,
    String? actualOutput,
    String? error,
    int? timeMs,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CodingCaseResult',
      'index': index,
      'isHidden': isHidden,
      'passed': passed,
      'verdict': verdict,
      if (input != null) 'input': input,
      if (expectedOutput != null) 'expectedOutput': expectedOutput,
      if (actualOutput != null) 'actualOutput': actualOutput,
      if (error != null) 'error': error,
      if (timeMs != null) 'timeMs': timeMs,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CodingCaseResult',
      'index': index,
      'isHidden': isHidden,
      'passed': passed,
      'verdict': verdict,
      if (input != null) 'input': input,
      if (expectedOutput != null) 'expectedOutput': expectedOutput,
      if (actualOutput != null) 'actualOutput': actualOutput,
      if (error != null) 'error': error,
      if (timeMs != null) 'timeMs': timeMs,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CodingCaseResultImpl extends CodingCaseResult {
  _CodingCaseResultImpl({
    required int index,
    required bool isHidden,
    required bool passed,
    required String verdict,
    String? input,
    String? expectedOutput,
    String? actualOutput,
    String? error,
    int? timeMs,
  }) : super._(
         index: index,
         isHidden: isHidden,
         passed: passed,
         verdict: verdict,
         input: input,
         expectedOutput: expectedOutput,
         actualOutput: actualOutput,
         error: error,
         timeMs: timeMs,
       );

  /// Returns a shallow copy of this [CodingCaseResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CodingCaseResult copyWith({
    int? index,
    bool? isHidden,
    bool? passed,
    String? verdict,
    Object? input = _Undefined,
    Object? expectedOutput = _Undefined,
    Object? actualOutput = _Undefined,
    Object? error = _Undefined,
    Object? timeMs = _Undefined,
  }) {
    return CodingCaseResult(
      index: index ?? this.index,
      isHidden: isHidden ?? this.isHidden,
      passed: passed ?? this.passed,
      verdict: verdict ?? this.verdict,
      input: input is String? ? input : this.input,
      expectedOutput: expectedOutput is String?
          ? expectedOutput
          : this.expectedOutput,
      actualOutput: actualOutput is String? ? actualOutput : this.actualOutput,
      error: error is String? ? error : this.error,
      timeMs: timeMs is int? ? timeMs : this.timeMs,
    );
  }
}

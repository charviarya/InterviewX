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

/// One input/expected-output pair of a coding challenge.
abstract class CodingTestCase
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CodingTestCase._({
    required this.input,
    required this.expectedOutput,
  });

  factory CodingTestCase({
    required String input,
    required String expectedOutput,
  }) = _CodingTestCaseImpl;

  factory CodingTestCase.fromJson(Map<String, dynamic> jsonSerialization) {
    return CodingTestCase(
      input: jsonSerialization['input'] as String,
      expectedOutput: jsonSerialization['expectedOutput'] as String,
    );
  }

  String input;

  String expectedOutput;

  /// Returns a shallow copy of this [CodingTestCase]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CodingTestCase copyWith({
    String? input,
    String? expectedOutput,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CodingTestCase',
      'input': input,
      'expectedOutput': expectedOutput,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CodingTestCase',
      'input': input,
      'expectedOutput': expectedOutput,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CodingTestCaseImpl extends CodingTestCase {
  _CodingTestCaseImpl({
    required String input,
    required String expectedOutput,
  }) : super._(
         input: input,
         expectedOutput: expectedOutput,
       );

  /// Returns a shallow copy of this [CodingTestCase]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CodingTestCase copyWith({
    String? input,
    String? expectedOutput,
  }) {
    return CodingTestCase(
      input: input ?? this.input,
      expectedOutput: expectedOutput ?? this.expectedOutput,
    );
  }
}

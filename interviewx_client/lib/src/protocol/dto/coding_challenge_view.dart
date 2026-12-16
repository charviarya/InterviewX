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
import '../coding_challenge.dart' as _ilix7ls1;

/// A challenge as a signed-in user may see it: no hidden test cases.
abstract class CodingChallengeView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CodingChallengeView._({
    required this.challenge,
    required this.testCount,
    required this.solved,
    required this.attempts,
  });

  factory CodingChallengeView({
    required _ilix7ls1.CodingChallenge challenge,
    required int testCount,
    required bool solved,
    required int attempts,
  }) = _CodingChallengeViewImpl;

  factory CodingChallengeView.fromJson(Map<String, dynamic> jsonSerialization) {
    return CodingChallengeView(
      challenge: _i2oid16p.Protocol().deserialize<_ilix7ls1.CodingChallenge>(
        jsonSerialization['challenge'],
      ),
      testCount: jsonSerialization['testCount'] as int,
      solved: _isc.BoolJsonExtension.fromJson(jsonSerialization['solved']),
      attempts: jsonSerialization['attempts'] as int,
    );
  }

  _ilix7ls1.CodingChallenge challenge;

  /// Sample plus hidden tests, so users know how many a submission runs.
  int testCount;

  bool solved;

  int attempts;

  /// Returns a shallow copy of this [CodingChallengeView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CodingChallengeView copyWith({
    _ilix7ls1.CodingChallenge? challenge,
    int? testCount,
    bool? solved,
    int? attempts,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CodingChallengeView',
      'challenge': challenge.toJson(),
      'testCount': testCount,
      'solved': solved,
      'attempts': attempts,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CodingChallengeView',
      'challenge': challenge.toJsonForProtocol(),
      'testCount': testCount,
      'solved': solved,
      'attempts': attempts,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CodingChallengeViewImpl extends CodingChallengeView {
  _CodingChallengeViewImpl({
    required _ilix7ls1.CodingChallenge challenge,
    required int testCount,
    required bool solved,
    required int attempts,
  }) : super._(
         challenge: challenge,
         testCount: testCount,
         solved: solved,
         attempts: attempts,
       );

  /// Returns a shallow copy of this [CodingChallengeView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CodingChallengeView copyWith({
    _ilix7ls1.CodingChallenge? challenge,
    int? testCount,
    bool? solved,
    int? attempts,
  }) {
    return CodingChallengeView(
      challenge: challenge ?? this.challenge.copyWith(),
      testCount: testCount ?? this.testCount,
      solved: solved ?? this.solved,
      attempts: attempts ?? this.attempts,
    );
  }
}

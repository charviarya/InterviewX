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
import '../question_bank.dart' as _i463x3f7;

/// A bank question and whether the caller bookmarked it. In list results the
/// model answer and explanation are removed; getQuestion returns them.
abstract class QuestionBankItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuestionBankItem._({
    required this.question,
    required this.bookmarked,
  });

  factory QuestionBankItem({
    required _i463x3f7.QuestionBank question,
    required bool bookmarked,
  }) = _QuestionBankItemImpl;

  factory QuestionBankItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestionBankItem(
      question: _i2oid16p.Protocol().deserialize<_i463x3f7.QuestionBank>(
        jsonSerialization['question'],
      ),
      bookmarked: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['bookmarked'],
      ),
    );
  }

  _i463x3f7.QuestionBank question;

  bool bookmarked;

  /// Returns a shallow copy of this [QuestionBankItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuestionBankItem copyWith({
    _i463x3f7.QuestionBank? question,
    bool? bookmarked,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestionBankItem',
      'question': question.toJson(),
      'bookmarked': bookmarked,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestionBankItem',
      'question': question.toJsonForProtocol(),
      'bookmarked': bookmarked,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _QuestionBankItemImpl extends QuestionBankItem {
  _QuestionBankItemImpl({
    required _i463x3f7.QuestionBank question,
    required bool bookmarked,
  }) : super._(
         question: question,
         bookmarked: bookmarked,
       );

  /// Returns a shallow copy of this [QuestionBankItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuestionBankItem copyWith({
    _i463x3f7.QuestionBank? question,
    bool? bookmarked,
  }) {
    return QuestionBankItem(
      question: question ?? this.question.copyWith(),
      bookmarked: bookmarked ?? this.bookmarked,
    );
  }
}

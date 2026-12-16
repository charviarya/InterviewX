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
import 'package:interviewx_server/src/generated/protocol.dart' as _iip2l6mm;
import 'package:serverpod/serverpod.dart' as _is;
import '../question_bank.dart' as _i463x3f7;

/// A bank question and whether the caller bookmarked it. In list results the
/// model answer and explanation are removed; getQuestion returns them.
abstract class QuestionBankItem
    implements _is.SerializableModel, _is.ProtocolSerialization {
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
      question: _iip2l6mm.Protocol().deserialize<_i463x3f7.QuestionBank>(
        jsonSerialization['question'],
      ),
      bookmarked: _is.BoolJsonExtension.fromJson(
        jsonSerialization['bookmarked'],
      ),
    );
  }

  _i463x3f7.QuestionBank question;

  bool bookmarked;

  /// Returns a shallow copy of this [QuestionBankItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

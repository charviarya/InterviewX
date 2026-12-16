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
import '../dto/question_bank_item.dart' as _i7gyvrpg;

abstract class QuestionBankPage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuestionBankPage._({
    required this.items,
    required this.total,
    required this.subjects,
  });

  factory QuestionBankPage({
    required List<_i7gyvrpg.QuestionBankItem> items,
    required int total,
    required List<String> subjects,
  }) = _QuestionBankPageImpl;

  factory QuestionBankPage.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestionBankPage(
      items: _i2oid16p.Protocol().deserialize<List<_i7gyvrpg.QuestionBankItem>>(
        jsonSerialization['items'],
      ),
      total: jsonSerialization['total'] as int,
      subjects: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['subjects'],
      ),
    );
  }

  List<_i7gyvrpg.QuestionBankItem> items;

  int total;

  List<String> subjects;

  /// Returns a shallow copy of this [QuestionBankPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuestionBankPage copyWith({
    List<_i7gyvrpg.QuestionBankItem>? items,
    int? total,
    List<String>? subjects,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestionBankPage',
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'total': total,
      'subjects': subjects.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestionBankPage',
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'total': total,
      'subjects': subjects.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _QuestionBankPageImpl extends QuestionBankPage {
  _QuestionBankPageImpl({
    required List<_i7gyvrpg.QuestionBankItem> items,
    required int total,
    required List<String> subjects,
  }) : super._(
         items: items,
         total: total,
         subjects: subjects,
       );

  /// Returns a shallow copy of this [QuestionBankPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuestionBankPage copyWith({
    List<_i7gyvrpg.QuestionBankItem>? items,
    int? total,
    List<String>? subjects,
  }) {
    return QuestionBankPage(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      total: total ?? this.total,
      subjects: subjects ?? this.subjects.map((e0) => e0).toList(),
    );
  }
}

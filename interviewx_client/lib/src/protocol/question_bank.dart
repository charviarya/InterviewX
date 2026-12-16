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
import 'enums/difficulty.dart' as _itkyyl7m;
import 'enums/question_category.dart' as _i1jwn7ia;

abstract class QuestionBank
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuestionBank._({
    this.id,
    required this.category,
    required this.subject,
    this.topic,
    required this.difficulty,
    required this.text,
    this.explanation,
    this.hint,
    this.sampleAnswer,
    required this.tags,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isDemo = isDemo ?? false,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory QuestionBank({
    int? id,
    required _i1jwn7ia.QuestionCategory category,
    required String subject,
    String? topic,
    required _itkyyl7m.Difficulty difficulty,
    required String text,
    String? explanation,
    String? hint,
    String? sampleAnswer,
    required List<String> tags,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuestionBankImpl;

  factory QuestionBank.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestionBank(
      id: jsonSerialization['id'] as int?,
      category: _i1jwn7ia.QuestionCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      subject: jsonSerialization['subject'] as String,
      topic: jsonSerialization['topic'] as String?,
      difficulty: _itkyyl7m.Difficulty.fromJson(
        (jsonSerialization['difficulty'] as String),
      ),
      text: jsonSerialization['text'] as String,
      explanation: jsonSerialization['explanation'] as String?,
      hint: jsonSerialization['hint'] as String?,
      sampleAnswer: jsonSerialization['sampleAnswer'] as String?,
      tags: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['tags'],
      ),
      isDemo: jsonSerialization['isDemo'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _i1jwn7ia.QuestionCategory category;

  String subject;

  String? topic;

  _itkyyl7m.Difficulty difficulty;

  String text;

  String? explanation;

  String? hint;

  String? sampleAnswer;

  List<String> tags;

  bool isDemo;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [QuestionBank]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuestionBank copyWith({
    int? id,
    _i1jwn7ia.QuestionCategory? category,
    String? subject,
    String? topic,
    _itkyyl7m.Difficulty? difficulty,
    String? text,
    String? explanation,
    String? hint,
    String? sampleAnswer,
    List<String>? tags,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestionBank',
      if (id != null) 'id': id,
      'category': category.toJson(),
      'subject': subject,
      if (topic != null) 'topic': topic,
      'difficulty': difficulty.toJson(),
      'text': text,
      if (explanation != null) 'explanation': explanation,
      if (hint != null) 'hint': hint,
      if (sampleAnswer != null) 'sampleAnswer': sampleAnswer,
      'tags': tags.toJson(),
      'isDemo': isDemo,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestionBank',
      if (id != null) 'id': id,
      'category': category.toJson(),
      'subject': subject,
      if (topic != null) 'topic': topic,
      'difficulty': difficulty.toJson(),
      'text': text,
      if (explanation != null) 'explanation': explanation,
      if (hint != null) 'hint': hint,
      if (sampleAnswer != null) 'sampleAnswer': sampleAnswer,
      'tags': tags.toJson(),
      'isDemo': isDemo,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuestionBankImpl extends QuestionBank {
  _QuestionBankImpl({
    int? id,
    required _i1jwn7ia.QuestionCategory category,
    required String subject,
    String? topic,
    required _itkyyl7m.Difficulty difficulty,
    required String text,
    String? explanation,
    String? hint,
    String? sampleAnswer,
    required List<String> tags,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         category: category,
         subject: subject,
         topic: topic,
         difficulty: difficulty,
         text: text,
         explanation: explanation,
         hint: hint,
         sampleAnswer: sampleAnswer,
         tags: tags,
         isDemo: isDemo,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuestionBank]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuestionBank copyWith({
    Object? id = _Undefined,
    _i1jwn7ia.QuestionCategory? category,
    String? subject,
    Object? topic = _Undefined,
    _itkyyl7m.Difficulty? difficulty,
    String? text,
    Object? explanation = _Undefined,
    Object? hint = _Undefined,
    Object? sampleAnswer = _Undefined,
    List<String>? tags,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuestionBank(
      id: id is int? ? id : this.id,
      category: category ?? this.category,
      subject: subject ?? this.subject,
      topic: topic is String? ? topic : this.topic,
      difficulty: difficulty ?? this.difficulty,
      text: text ?? this.text,
      explanation: explanation is String? ? explanation : this.explanation,
      hint: hint is String? ? hint : this.hint,
      sampleAnswer: sampleAnswer is String? ? sampleAnswer : this.sampleAnswer,
      tags: tags ?? this.tags.map((e0) => e0).toList(),
      isDemo: isDemo ?? this.isDemo,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

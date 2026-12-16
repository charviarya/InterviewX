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
import '../answer_evaluation.dart' as _iems2go0;
import '../interview_answer.dart' as _ivoijo9u;
import '../interview_question.dart' as _i93oivuh;

/// One question in a finished interview with what the owner answered and how
/// it was evaluated. referenceAnswer and explanation come from the question
/// bank and exist only for bank questions; they are sent only after the
/// interview has ended.
abstract class ReportItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReportItem._({
    required this.question,
    this.answer,
    this.evaluation,
    this.referenceAnswer,
    this.explanation,
  });

  factory ReportItem({
    required _i93oivuh.InterviewQuestion question,
    _ivoijo9u.InterviewAnswer? answer,
    _iems2go0.AnswerEvaluation? evaluation,
    String? referenceAnswer,
    String? explanation,
  }) = _ReportItemImpl;

  factory ReportItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReportItem(
      question: _i2oid16p.Protocol().deserialize<_i93oivuh.InterviewQuestion>(
        jsonSerialization['question'],
      ),
      answer: jsonSerialization['answer'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_ivoijo9u.InterviewAnswer>(
              jsonSerialization['answer'],
            ),
      evaluation: jsonSerialization['evaluation'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iems2go0.AnswerEvaluation>(
              jsonSerialization['evaluation'],
            ),
      referenceAnswer: jsonSerialization['referenceAnswer'] as String?,
      explanation: jsonSerialization['explanation'] as String?,
    );
  }

  _i93oivuh.InterviewQuestion question;

  _ivoijo9u.InterviewAnswer? answer;

  _iems2go0.AnswerEvaluation? evaluation;

  String? referenceAnswer;

  String? explanation;

  /// Returns a shallow copy of this [ReportItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReportItem copyWith({
    _i93oivuh.InterviewQuestion? question,
    _ivoijo9u.InterviewAnswer? answer = const _UndefinedReportItem$answer(),
    _iems2go0.AnswerEvaluation? evaluation =
        const _UndefinedReportItem$evaluation(),
    String? referenceAnswer,
    String? explanation,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReportItem',
      'question': question.toJson(),
      if (answer != null) 'answer': answer?.toJson(),
      if (evaluation != null) 'evaluation': evaluation?.toJson(),
      if (referenceAnswer != null) 'referenceAnswer': referenceAnswer,
      if (explanation != null) 'explanation': explanation,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReportItem',
      'question': question.toJsonForProtocol(),
      if (answer != null) 'answer': answer?.toJsonForProtocol(),
      if (evaluation != null) 'evaluation': evaluation?.toJsonForProtocol(),
      if (referenceAnswer != null) 'referenceAnswer': referenceAnswer,
      if (explanation != null) 'explanation': explanation,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedReportItem$answer extends _isc.UndefinedSentinel
    implements _ivoijo9u.InterviewAnswer {
  const _UndefinedReportItem$answer();
}

class _UndefinedReportItem$evaluation extends _isc.UndefinedSentinel
    implements _iems2go0.AnswerEvaluation {
  const _UndefinedReportItem$evaluation();
}

class _ReportItemImpl extends ReportItem {
  _ReportItemImpl({
    required _i93oivuh.InterviewQuestion question,
    _ivoijo9u.InterviewAnswer? answer,
    _iems2go0.AnswerEvaluation? evaluation,
    String? referenceAnswer,
    String? explanation,
  }) : super._(
         question: question,
         answer: answer,
         evaluation: evaluation,
         referenceAnswer: referenceAnswer,
         explanation: explanation,
       );

  /// Returns a shallow copy of this [ReportItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReportItem copyWith({
    _i93oivuh.InterviewQuestion? question,
    _ivoijo9u.InterviewAnswer? answer = const _UndefinedReportItem$answer(),
    _iems2go0.AnswerEvaluation? evaluation =
        const _UndefinedReportItem$evaluation(),
    Object? referenceAnswer = _Undefined,
    Object? explanation = _Undefined,
  }) {
    return ReportItem(
      question: question ?? this.question.copyWith(),
      answer: answer is _isc.UndefinedSentinel
          ? this.answer?.copyWith()
          : answer,
      evaluation: evaluation is _isc.UndefinedSentinel
          ? this.evaluation?.copyWith()
          : evaluation,
      referenceAnswer: referenceAnswer is String?
          ? referenceAnswer
          : this.referenceAnswer,
      explanation: explanation is String? ? explanation : this.explanation,
    );
  }
}

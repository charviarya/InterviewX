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
import '../interview_answer.dart' as _ivoijo9u;
import '../interview_question.dart' as _i93oivuh;
import '../interview_session.dart' as _i4idxlbf;

/// An interview with its questions and the caller's answers. Built on the
/// server for the owner only. Never contains model answers or hints the
/// user did not enable.
abstract class InterviewView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InterviewView._({
    required this.session,
    required this.questions,
    required this.answers,
    this.currentQuestionId,
    this.notice,
  });

  factory InterviewView({
    required _i4idxlbf.InterviewSession session,
    required List<_i93oivuh.InterviewQuestion> questions,
    required List<_ivoijo9u.InterviewAnswer> answers,
    int? currentQuestionId,
    String? notice,
  }) = _InterviewViewImpl;

  factory InterviewView.fromJson(Map<String, dynamic> jsonSerialization) {
    return InterviewView(
      session: _i2oid16p.Protocol().deserialize<_i4idxlbf.InterviewSession>(
        jsonSerialization['session'],
      ),
      questions: _i2oid16p.Protocol()
          .deserialize<List<_i93oivuh.InterviewQuestion>>(
            jsonSerialization['questions'],
          ),
      answers: _i2oid16p.Protocol()
          .deserialize<List<_ivoijo9u.InterviewAnswer>>(
            jsonSerialization['answers'],
          ),
      currentQuestionId: jsonSerialization['currentQuestionId'] as int?,
      notice: jsonSerialization['notice'] as String?,
    );
  }

  _i4idxlbf.InterviewSession session;

  List<_i93oivuh.InterviewQuestion> questions;

  List<_ivoijo9u.InterviewAnswer> answers;

  int? currentQuestionId;

  String? notice;

  /// Returns a shallow copy of this [InterviewView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InterviewView copyWith({
    _i4idxlbf.InterviewSession? session,
    List<_i93oivuh.InterviewQuestion>? questions,
    List<_ivoijo9u.InterviewAnswer>? answers,
    int? currentQuestionId,
    String? notice,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InterviewView',
      'session': session.toJson(),
      'questions': questions.toJson(valueToJson: (v) => v.toJson()),
      'answers': answers.toJson(valueToJson: (v) => v.toJson()),
      if (currentQuestionId != null) 'currentQuestionId': currentQuestionId,
      if (notice != null) 'notice': notice,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InterviewView',
      'session': session.toJsonForProtocol(),
      'questions': questions.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'answers': answers.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (currentQuestionId != null) 'currentQuestionId': currentQuestionId,
      if (notice != null) 'notice': notice,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InterviewViewImpl extends InterviewView {
  _InterviewViewImpl({
    required _i4idxlbf.InterviewSession session,
    required List<_i93oivuh.InterviewQuestion> questions,
    required List<_ivoijo9u.InterviewAnswer> answers,
    int? currentQuestionId,
    String? notice,
  }) : super._(
         session: session,
         questions: questions,
         answers: answers,
         currentQuestionId: currentQuestionId,
         notice: notice,
       );

  /// Returns a shallow copy of this [InterviewView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InterviewView copyWith({
    _i4idxlbf.InterviewSession? session,
    List<_i93oivuh.InterviewQuestion>? questions,
    List<_ivoijo9u.InterviewAnswer>? answers,
    Object? currentQuestionId = _Undefined,
    Object? notice = _Undefined,
  }) {
    return InterviewView(
      session: session ?? this.session.copyWith(),
      questions:
          questions ?? this.questions.map((e0) => e0.copyWith()).toList(),
      answers: answers ?? this.answers.map((e0) => e0.copyWith()).toList(),
      currentQuestionId: currentQuestionId is int?
          ? currentQuestionId
          : this.currentQuestionId,
      notice: notice is String? ? notice : this.notice,
    );
  }
}

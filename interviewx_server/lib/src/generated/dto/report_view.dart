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
import '../dto/report_item.dart' as _i6mhnjt7;
import '../interview_report.dart' as _id2icacn;
import '../interview_session.dart' as _i4idxlbf;

/// Everything the report screen needs for one finished interview. Built on the
/// server for the owner only.
abstract class ReportView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  ReportView._({
    required this.session,
    required this.items,
    this.report,
    required this.dimensionAverages,
    required this.pendingAnswerIds,
    required this.aiAvailable,
  });

  factory ReportView({
    required _i4idxlbf.InterviewSession session,
    required List<_i6mhnjt7.ReportItem> items,
    _id2icacn.InterviewReport? report,
    required Map<String, double> dimensionAverages,
    required List<int> pendingAnswerIds,
    required bool aiAvailable,
  }) = _ReportViewImpl;

  factory ReportView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReportView(
      session: _iip2l6mm.Protocol().deserialize<_i4idxlbf.InterviewSession>(
        jsonSerialization['session'],
      ),
      items: _iip2l6mm.Protocol().deserialize<List<_i6mhnjt7.ReportItem>>(
        jsonSerialization['items'],
      ),
      report: jsonSerialization['report'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_id2icacn.InterviewReport>(
              jsonSerialization['report'],
            ),
      dimensionAverages: _iip2l6mm.Protocol().deserialize<Map<String, double>>(
        jsonSerialization['dimensionAverages'],
      ),
      pendingAnswerIds: _iip2l6mm.Protocol().deserialize<List<int>>(
        jsonSerialization['pendingAnswerIds'],
      ),
      aiAvailable: _is.BoolJsonExtension.fromJson(
        jsonSerialization['aiAvailable'],
      ),
    );
  }

  _i4idxlbf.InterviewSession session;

  List<_i6mhnjt7.ReportItem> items;

  _id2icacn.InterviewReport? report;

  Map<String, double> dimensionAverages;

  List<int> pendingAnswerIds;

  bool aiAvailable;

  /// Returns a shallow copy of this [ReportView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ReportView copyWith({
    _i4idxlbf.InterviewSession? session,
    List<_i6mhnjt7.ReportItem>? items,
    _id2icacn.InterviewReport? report = const _UndefinedReportView$report(),
    Map<String, double>? dimensionAverages,
    List<int>? pendingAnswerIds,
    bool? aiAvailable,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReportView',
      'session': session.toJson(),
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      if (report != null) 'report': report?.toJson(),
      'dimensionAverages': dimensionAverages.toJson(),
      'pendingAnswerIds': pendingAnswerIds.toJson(),
      'aiAvailable': aiAvailable,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReportView',
      'session': session.toJsonForProtocol(),
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (report != null) 'report': report?.toJsonForProtocol(),
      'dimensionAverages': dimensionAverages.toJson(),
      'pendingAnswerIds': pendingAnswerIds.toJson(),
      'aiAvailable': aiAvailable,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedReportView$report extends _is.UndefinedSentinel
    implements _id2icacn.InterviewReport {
  const _UndefinedReportView$report();
}

class _ReportViewImpl extends ReportView {
  _ReportViewImpl({
    required _i4idxlbf.InterviewSession session,
    required List<_i6mhnjt7.ReportItem> items,
    _id2icacn.InterviewReport? report,
    required Map<String, double> dimensionAverages,
    required List<int> pendingAnswerIds,
    required bool aiAvailable,
  }) : super._(
         session: session,
         items: items,
         report: report,
         dimensionAverages: dimensionAverages,
         pendingAnswerIds: pendingAnswerIds,
         aiAvailable: aiAvailable,
       );

  /// Returns a shallow copy of this [ReportView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ReportView copyWith({
    _i4idxlbf.InterviewSession? session,
    List<_i6mhnjt7.ReportItem>? items,
    _id2icacn.InterviewReport? report = const _UndefinedReportView$report(),
    Map<String, double>? dimensionAverages,
    List<int>? pendingAnswerIds,
    bool? aiAvailable,
  }) {
    return ReportView(
      session: session ?? this.session.copyWith(),
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      report: report is _is.UndefinedSentinel
          ? this.report?.copyWith()
          : report,
      dimensionAverages:
          dimensionAverages ??
          this.dimensionAverages.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      pendingAnswerIds:
          pendingAnswerIds ?? this.pendingAnswerIds.map((e0) => e0).toList(),
      aiAvailable: aiAvailable ?? this.aiAvailable,
    );
  }
}

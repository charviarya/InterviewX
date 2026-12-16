import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth/auth_guard.dart';
import '../services/resume/resume_service.dart';

/// Resumes and job descriptions for the signed-in user. The user id always
/// comes from the session; a resume id that is not theirs behaves as missing.
class ResumeEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Reads a PDF or DOCX (up to 2 MB), keeps only its text and analysis.
  Future<ResumeView> uploadResume(
          Session session, String fileName, ByteData data) =>
      ResumeService.upload(
          session, AuthGuard.requireUserId(session), fileName, data);

  Future<List<ResumeView>> listResumes(Session session) =>
      ResumeService.list(session, AuthGuard.requireUserId(session));

  Future<ResumeView> getResume(Session session, int resumeId) =>
      ResumeService.get(session, AuthGuard.requireUserId(session), resumeId);

  /// Re-analyzes for a target role. [useAi] sends the resume text to the
  /// configured AI provider, so the app only sets it after the user agrees.
  Future<ResumeView> analyzeResume(
    Session session, {
    required int resumeId,
    String? targetRole,
    required bool useAi,
  }) =>
      ResumeService.analyze(session, AuthGuard.requireUserId(session),
          resumeId: resumeId, targetRole: targetRole, useAi: useAi);

  Future<void> deleteResume(Session session, int resumeId) =>
      ResumeService.delete(session, AuthGuard.requireUserId(session), resumeId);

  Future<JobDescriptionAnalysis> analyzeJobDescription(
    Session session, {
    required String text,
    String? targetRole,
    int? resumeId,
  }) =>
      ResumeService.analyzeJobDescription(
          session, AuthGuard.requireUserId(session),
          text: text, targetRole: targetRole, resumeId: resumeId);
}

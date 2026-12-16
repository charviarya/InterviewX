import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../core/api/client.dart';
import 'auth_state.dart';

/// The signed-in user's resumes with their latest analysis, newest first.
/// Never contains resume text: the server keeps that to itself.
final resumesProvider = FutureProvider.autoDispose<List<ResumeView>>((ref) async {
  if (!ref.watch(authProvider)) return const [];
  return ref.watch(resumeRepositoryProvider).list();
});

/// Everything the resume pages ask of the server. Pages go through this so
/// tests can replace it; the default talks to the Serverpod endpoint.
abstract class ResumeRepository {
  Future<List<ResumeView>> list();
  Future<ResumeView> upload(String fileName, Uint8List bytes);
  Future<ResumeView> analyze(
      {required int resumeId, String? targetRole, required bool useAi});
  Future<void> delete(int resumeId);
  Future<JobDescriptionAnalysis> analyzeJobDescription(
      {required String text, String? targetRole, int? resumeId});
}

class ServerResumeRepository implements ResumeRepository {
  @override
  Future<List<ResumeView>> list() => client.resume.listResumes();

  @override
  Future<ResumeView> upload(String fileName, Uint8List bytes) =>
      client.resume.uploadResume(
          fileName,
          ByteData.view(bytes.buffer, bytes.offsetInBytes, bytes.lengthInBytes));

  @override
  Future<ResumeView> analyze(
          {required int resumeId, String? targetRole, required bool useAi}) =>
      client.resume.analyzeResume(
          resumeId: resumeId, targetRole: targetRole, useAi: useAi);

  @override
  Future<void> delete(int resumeId) => client.resume.deleteResume(resumeId);

  @override
  Future<JobDescriptionAnalysis> analyzeJobDescription(
          {required String text, String? targetRole, int? resumeId}) =>
      client.resume.analyzeJobDescription(
          text: text, targetRole: targetRole, resumeId: resumeId);
}

final resumeRepositoryProvider =
    Provider<ResumeRepository>((ref) => ServerResumeRepository());

/// Values the Start Interview page should begin with, set by the resume and
/// job-description pages when the user chooses "Start an interview".
class StartPrefill {
  final int? resumeId;
  final String? jobDescription;
  final String? jobRole;
  final ExperienceLevel? experience;
  const StartPrefill({this.resumeId, this.jobDescription, this.jobRole, this.experience});
}

class StartPrefillNotifier extends Notifier<StartPrefill?> {
  @override
  StartPrefill? build() => null;

  void set(StartPrefill value) => state = value;
  void clear() => state = null;
}

final startPrefillProvider =
    NotifierProvider<StartPrefillNotifier, StartPrefill?>(StartPrefillNotifier.new);

/// A file the user chose, already read into memory.
class PickedResume {
  final String name;
  final Uint8List bytes;
  const PickedResume(this.name, this.bytes);
}

/// Opens the browser's file chooser. Tests replace this with a fake.
typedef ResumePicker = Future<PickedResume?> Function();

const maxResumeBytes = 2 * 1024 * 1024;

final resumePickerProvider = Provider<ResumePicker>((ref) => () async {
      final file = await FilePicker.pickFile(
          type: FileType.custom, allowedExtensions: const ['pdf', 'docx']);
      if (file == null) return null;
      final size = await file.length() ?? 0;
      if (size > maxResumeBytes) {
        throw StateError('too large');
      }
      return PickedResume(file.name, await file.readAsBytes());
    });

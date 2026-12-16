// Developer tool: prints the text the app would extract from a resume file.
// Usage: dart run tool/extract_check.dart path/to/resume.pdf|docx
import 'dart:io';

import 'package:interviewx_server/src/services/resume/docx_text_extractor.dart';
import 'package:interviewx_server/src/services/resume/pdf_text_extractor.dart';

Future<void> main(List<String> args) async {
  final bytes = File(args.first).readAsBytesSync();
  final text = args.first.toLowerCase().endsWith('.pdf')
      ? await PdfTextExtractor.extract(bytes)
      : DocxTextExtractor.extract(bytes);
  stdout.writeln(text);
}

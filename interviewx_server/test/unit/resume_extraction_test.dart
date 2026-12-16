import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:test/test.dart';

import 'package:interviewx_server/src/services/resume/docx_text_extractor.dart';
import 'package:interviewx_server/src/services/resume/extraction_error.dart';
import 'package:interviewx_server/src/services/resume/pdf_text_extractor.dart';

Uint8List fixture(String name) => File('test/fixtures/$name').readAsBytesSync();

Uint8List zip(Map<String, List<int>> files) {
  final a = Archive();
  files.forEach((name, data) => a.addFile(ArchiveFile(name, data.length, data)));
  return Uint8List.fromList(ZipEncoder().encode(a));
}

Matcher extractionError([String? text]) => throwsA(isA<ExtractionError>().having(
    (e) => e.message.toLowerCase(), 'message', text == null ? anything : contains(text)));

void main() {
  group('DOCX extraction', () {
    final text = DocxTextExtractor.extract(fixture('arjun_resume.docx'));

    test('reads headings, paragraphs, tables and bullets in order', () {
      expect(text, contains('Arjun Example'));
      expect(text, contains('Technical Skills'));
      expect(text, contains('Pandas, NumPy, Excel, Power BI'));
      expect(text, contains('Built a Power BI dashboard'));
      expect(text.indexOf('Technical Skills'), lessThan(text.indexOf('Certifications')));
    });

    test('keeps tabs so a date stays apart from its title', () {
      expect(text, contains('Sales Dashboard\tOct 2023'));
    });

    test('rejects a file that is not a zip', () {
      expect(() => DocxTextExtractor.extract(Uint8List.fromList(List.filled(200, 7))),
          extractionError());
    });

    test('rejects a zip that is not a Word document', () {
      expect(() => DocxTextExtractor.extract(zip({'hello.txt': [104, 105]})),
          extractionError());
    });

    test('rejects documents carrying macros', () {
      final bytes = zip({
        'word/document.xml': '<w:document xmlns:w="x"/>'.codeUnits,
        'word/vbaProject.bin': [1, 2, 3],
      });
      expect(() => DocxTextExtractor.extract(bytes), extractionError('macro'));
    });

    test('rejects entries that try to escape the folder', () {
      final bytes = zip({
        'word/document.xml': '<w:document xmlns:w="x"/>'.codeUnits,
        '../evil.txt': [1],
      });
      expect(() => DocxTextExtractor.extract(bytes), extractionError());
    });

    test('rejects a decompression bomb without unpacking it', () {
      final big = List<int>.filled(DocxTextExtractor.maxDocumentXmlBytes + 1024, 0x20);
      final bytes = zip({'word/document.xml': big});
      expect(bytes.length, lessThan(100 * 1024), reason: 'the bomb is small on disk');
      expect(() => DocxTextExtractor.extract(bytes), extractionError());
    });
  });

  group('PDF extraction', () {
    test('reads a real browser-made resume with headings and lines intact', () async {
      final text = await PdfTextExtractor.extract(fixture('jane_resume_chrome.pdf'));
      expect(text, contains('Jane Sample'));
      expect(text, contains('SKILLS'));
      expect(text, contains('Python, Java, SQL, JavaScript, Bash'));
      expect(text, contains('Spring Boot'));
      expect(text, contains('Built 12 REST endpoints in Django'));
      expect(text, contains('AWS Certified Cloud Practitioner'));
      // A date pushed to the right edge is kept apart from its title.
      expect(text, contains('Software Engineer, Northwind Labs Jan 2023 - Present'));
    });

    test('returns almost nothing for a PDF with no text layer', () async {
      final text = await PdfTextExtractor.extract(fixture('scanned_like.pdf'));
      expect(text.trim().length, lessThan(20));
    });

    test('rejects bytes that are not a PDF', () async {
      await expectLater(
          PdfTextExtractor.extract(Uint8List.fromList('%PDF-1.4 garbage'.codeUnits)),
          throwsA(isA<ExtractionError>()));
    });

    test('rejects an encrypted PDF', () async {
      final bytes = Uint8List.fromList(fixture('jane_resume_chrome.pdf'));
      // Add an /Encrypt entry to the trailer so the check is exercised.
      final s = String.fromCharCodes(bytes);
      final i = s.lastIndexOf('trailer');
      expect(i, greaterThan(0));
      final patched = s.replaceFirst('trailer', 'trailer\n<< /Encrypt 1 0 R >>\n%', i);
      // The patched file may fail to parse (still an ExtractionError) or be
      // recognised as encrypted; both must be refused, never read.
      await expectLater(PdfTextExtractor.extract(Uint8List.fromList(patched.codeUnits)),
          throwsA(isA<ExtractionError>()));
    });
  });
}

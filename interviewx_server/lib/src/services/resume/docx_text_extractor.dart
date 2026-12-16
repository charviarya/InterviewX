import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:xml/xml.dart';

import 'extraction_error.dart';

/// Reads the text of a .docx file.
///
/// A .docx is a zip archive. Only `word/document.xml` is read, and only after
/// the archive passes size checks, so a "zip bomb" cannot use up memory.
/// Nothing in the file is executed: macros (`vbaProject.bin`) make the file
/// get rejected, and the XML parser does not follow external entities.
class DocxTextExtractor {
  DocxTextExtractor._();

  /// Largest `word/document.xml` we will unpack.
  static const maxDocumentXmlBytes = 6 * 1024 * 1024;

  /// Largest total unpacked size of everything in the archive.
  static const maxTotalUnpackedBytes = 40 * 1024 * 1024;
  static const maxEntries = 600;

  static String extract(Uint8List bytes) {
    final Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(bytes);
    } catch (_) {
      throw const ExtractionError('This file is not a valid .docx document.');
    }
    if (archive.length > maxEntries) {
      throw const ExtractionError('This document has an unusual structure and was not opened.');
    }

    var total = 0;
    ArchiveFile? document;
    for (final entry in archive) {
      final name = entry.name.replaceAll('\\', '/');
      if (name.contains('..') || name.startsWith('/')) {
        throw const ExtractionError('This document has an unusual structure and was not opened.');
      }
      total += entry.size;
      if (total > maxTotalUnpackedBytes) {
        throw const ExtractionError('This document expands to an unusually large size and was not opened.');
      }
      if (name.toLowerCase().contains('vbaproject')) {
        throw const ExtractionError('Documents with macros are not accepted. Save a copy without macros and try again.');
      }
      if (name == 'word/document.xml') document = entry;
    }
    if (document == null) {
      throw const ExtractionError('This file does not look like a Word document.');
    }
    if (document.size > maxDocumentXmlBytes) {
      throw const ExtractionError('The document text is too large to read.');
    }

    final Uint8List raw;
    try {
      raw = Uint8List.fromList(document.content as List<int>);
    } catch (_) {
      throw const ExtractionError('This document could not be read.');
    }
    if (raw.length > maxDocumentXmlBytes) {
      throw const ExtractionError('The document text is too large to read.');
    }

    final XmlDocument xml;
    try {
      xml = XmlDocument.parse(utf8.decode(raw, allowMalformed: true));
    } catch (_) {
      throw const ExtractionError('This document could not be read.');
    }
    return _text(xml);
  }

  static String _text(XmlDocument xml) {
    final out = StringBuffer();
    final root = xml.rootElement;
    final body = root.findElements('body', namespaceUri: '*').firstOrNull ?? root;
    _walk(body, out);
    return out.toString();
  }

  static void _walk(XmlElement element, StringBuffer out) {
    for (final child in element.children) {
      if (child is! XmlElement) continue;
      switch (child.name.local) {
        case 'p':
          _paragraph(child, out);
          out.write('\n');
        case 'tc':
          // A table cell: its paragraphs end in newlines, which keeps cells on
          // separate lines, so skills tables stay readable.
          _walk(child, out);
        case 'Fallback':
          // Word writes text boxes twice (Choice and Fallback); read one.
          break;
        default:
          _walk(child, out);
      }
    }
  }

  static void _paragraph(XmlElement p, StringBuffer out) {
    for (final node in p.descendantElements) {
      if (_insideFallback(node)) continue;
      switch (node.name.local) {
        case 't':
          out.write(node.innerText);
        case 'tab':
          out.write('\t');
        case 'br' || 'cr':
          out.write('\n');
        case 'noBreakHyphen':
          out.write('-');
      }
    }
  }

  static bool _insideFallback(XmlElement node) {
    XmlNode? current = node.parent;
    while (current is XmlElement) {
      if (current.name.local == 'Fallback') return true;
      current = current.parent;
    }
    return false;
  }
}

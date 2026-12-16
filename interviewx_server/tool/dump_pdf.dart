// Developer tool: prints the first decoded page content stream of a PDF.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dart_pdf_reader/dart_pdf_reader.dart';

Future<void> main(List<String> args) async {
  final doc = await PDFParser(ByteStream(File(args.first).readAsBytesSync())).parse();
  final pages = await (await doc.catalog).getPages();
  final page = pages.getPageAtIndex(0);
  final streams = await page.contentStreams;
  for (final s in streams!) {
    final raw = await s.readRaw();
    final data = Uint8List.fromList(ZLibDecoder().convert(raw));
    stdout.writeln(latin1.decode(data.sublist(args.length > 1 ? int.parse(args[1]) : 0, data.length < (args.length > 2 ? int.parse(args[2]) : 1800) ? data.length : (args.length > 2 ? int.parse(args[2]) : 1800))));
  }
}

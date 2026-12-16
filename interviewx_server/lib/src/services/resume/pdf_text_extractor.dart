import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dart_pdf_reader/dart_pdf_reader.dart';

import 'extraction_error.dart';

/// Reads the text of a PDF file that contains real text (not a scan).
///
/// Nothing in the PDF is executed. The file is parsed by `dart_pdf_reader`,
/// then each page's text-drawing instructions are read with the limits below,
/// so a damaged or hostile file can only fail, not exhaust memory or time.
/// Encrypted PDFs, scanned images and other filters than Flate are not read.
class PdfTextExtractor {
  PdfTextExtractor._();

  static const maxPages = 15;
  static const maxRawStreamBytes = 6 * 1024 * 1024;
  static const maxDecodedStreamBytes = 8 * 1024 * 1024;
  static const maxChars = 90000;
  static const maxTokensPerStream = 400000;

  static Future<String> extract(Uint8List bytes) async {
    final PDFDocument doc;
    try {
      doc = await PDFParser(ByteStream(bytes)).parse();
    } catch (_) {
      throw const ExtractionError('This PDF could not be read. It may be damaged.');
    }
    if (doc.mainTrailer[const PDFName('Encrypt')] != null) {
      throw const ExtractionError(
          'This PDF is password protected. Save an unprotected copy and try again.');
    }

    final PDFPages pages;
    try {
      pages = await (await doc.catalog).getPages();
    } catch (_) {
      throw const ExtractionError('This PDF could not be read. It may be damaged.');
    }

    final out = StringBuffer();
    final count = pages.pageCount < maxPages ? pages.pageCount : maxPages;
    for (var i = 0; i < count && out.length < maxChars; i++) {
      try {
        final page = pages.getPageAtIndex(i);
        final text = await _pageText(doc, page);
        if (text.trim().isNotEmpty) {
          out.writeln(text);
          out.writeln();
        }
      } on ExtractionError {
        rethrow;
      } catch (_) {
        // One unreadable page does not stop the others.
      }
    }
    final text = out.toString();
    return text.length > maxChars ? text.substring(0, maxChars) : text;
  }

  // ---------------------------------------------------------------- pages

  static Future<String> _pageText(PDFDocument doc, PDFPageObjectNode page) async {
    final resolver = page.objectResolver;
    final fonts = await _fontsOf(doc, page, resolver);
    final streams = await page.contentStreams;
    if (streams == null) return '';

    final interpreter = _Interpreter(fonts);
    for (final s in streams) {
      final data = await _decode(s, resolver);
      if (data == null) continue;
      interpreter.run(data);
    }
    return interpreter.result();
  }

  static Future<Map<String, _FontDecoder>> _fontsOf(
      PDFDocument doc, PDFPageObjectNode page, ObjectResolver resolver) async {
    final result = <String, _FontDecoder>{};
    final resources = await resolver.resolve<PDFObject>(
        page.getOrInherited<PDFObject>(const PDFName('Resources')));
    if (resources is! PDFDictionary) return result;
    final fontDict = await resolver.resolve<PDFObject>(resources[const PDFName('Font')]);
    if (fontDict is! PDFDictionary) return result;
    for (final entry in fontDict.entries.entries) {
      try {
        final font = await resolver.resolve<PDFObject>(entry.value);
        if (font is PDFDictionary) {
          result[entry.key.value] = await _FontDecoder.load(font, resolver);
        }
      } catch (_) {
        result[entry.key.value] = _FontDecoder.unreadable();
      }
    }
    return result;
  }

  // -------------------------------------------------------------- streams

  /// Decodes a stream when it uses no filter or only Flate, with a hard cap on
  /// the decoded size. Other filters return null (the stream is skipped).
  static Future<Uint8List?> _decode(PDFStreamObject stream, ObjectResolver resolver) async {
    if (stream.length > maxRawStreamBytes) return null;
    final filter = await resolver.resolve<PDFObject>(stream.dictionary[const PDFName('Filter')]);
    final names = <String>[];
    if (filter is PDFName) {
      names.add(filter.value);
    } else if (filter is PDFArray) {
      for (final f in filter) {
        final r = await resolver.resolve<PDFObject>(f);
        if (r is PDFName) names.add(r.value);
      }
    } else if (filter != null) {
      return null;
    }
    final Uint8List raw;
    try {
      raw = await stream.readRaw();
    } catch (_) {
      return null;
    }
    if (names.isEmpty) return raw.length > maxDecodedStreamBytes ? null : raw;
    if (names.length == 1 && (names.first == 'FlateDecode' || names.first == 'Fl')) {
      return _inflate(raw);
    }
    return null;
  }

  static Uint8List? _inflate(Uint8List raw) {
    final out = BytesBuilder(copy: false);
    final sink = _CappedSink(out, maxDecodedStreamBytes);
    try {
      final conv = ZLibCodec().decoder.startChunkedConversion(sink);
      const slice = 16 * 1024;
      for (var i = 0; i < raw.length; i += slice) {
        final end = i + slice < raw.length ? i + slice : raw.length;
        conv.add(raw.sublist(i, end));
      }
      conv.close();
    } on _TooLarge {
      return null;
    } catch (_) {
      // A truncated stream still yields the text decoded so far.
      return out.length > 0 ? out.toBytes() : null;
    }
    return out.toBytes();
  }
}

class _TooLarge implements Exception {}

class _CappedSink extends ByteConversionSinkBase {
  final BytesBuilder _out;
  final int _cap;
  _CappedSink(this._out, this._cap);

  @override
  void add(List<int> chunk) {
    if (_out.length + chunk.length > _cap) throw _TooLarge();
    _out.add(chunk);
  }

  @override
  void close() {}
}

// ------------------------------------------------------------------ fonts

/// Turns the character codes of one font into text.
class _FontDecoder {
  final Map<int, String> _map;
  final int codeBytes;
  final bool readable;

  _FontDecoder(this._map, this.codeBytes, {this.readable = true});
  factory _FontDecoder.unreadable() => _FontDecoder({}, 1, readable: false);

  static Future<_FontDecoder> load(PDFDictionary font, ObjectResolver resolver) async {
    final subtype = await resolver.resolve<PDFObject>(font[const PDFName('Subtype')]);
    final isType0 = subtype is PDFName && subtype.value == 'Type0';

    final map = <int, String>{};
    var codeBytes = isType0 ? 2 : 1;
    var haveToUnicode = false;

    final tu = await resolver.resolve<PDFObject>(font[const PDFName('ToUnicode')]);
    if (tu is PDFStreamObject) {
      final data = await PdfTextExtractor._decode(tu, resolver);
      if (data != null) {
        final cmap = _CMap.parse(latin1.decode(data, allowInvalid: true));
        map.addAll(cmap.map);
        if (cmap.map.isNotEmpty) {
          haveToUnicode = true;
          codeBytes = cmap.codeBytes ?? codeBytes;
        }
      }
    }

    if (!isType0) {
      // Simple fonts: start from the usual Latin encoding, then apply any
      // /Differences the file declares (this is where ligatures like "fi" live).
      final encoding = await resolver.resolve<PDFObject>(font[const PDFName('Encoding')]);
      if (encoding is PDFDictionary) {
        final diff = await resolver.resolve<PDFObject>(encoding[const PDFName('Differences')]);
        if (diff is PDFArray) {
          var code = 0;
          for (final item in diff) {
            final v = await resolver.resolve<PDFObject>(item);
            if (v is PDFNumber) {
              code = v.toInt();
            } else if (v is PDFName) {
              final text = _glyphToText(v.value);
              if (text != null && !map.containsKey(code)) map[code] = text;
              code++;
            }
          }
        }
      }
      return _FontDecoder(map, 1);
    }
    // A Type0 font without a ToUnicode map cannot be turned into text.
    return _FontDecoder(map, codeBytes, readable: haveToUnicode);
  }

  String decode(Uint8List bytes) {
    if (!readable) return '';
    final out = StringBuffer();
    if (codeBytes == 2) {
      for (var i = 0; i + 1 < bytes.length; i += 2) {
        final code = (bytes[i] << 8) | bytes[i + 1];
        out.write(_map[code] ?? '');
      }
    } else {
      for (final b in bytes) {
        out.write(_map[b] ?? _latin(b));
      }
    }
    return out.toString();
  }

  static String _latin(int b) {
    if (b == 0x09) return ' ';
    if (b >= 0x20 && b < 0x7F) return String.fromCharCode(b);
    if (b >= 0xA0) return String.fromCharCode(b);
    return _cp1252[b] ?? '';
  }

  static const _cp1252 = <int, String>{
    0x80: '€', 0x82: ',', 0x83: 'f', 0x84: '"', 0x85: '…', 0x8B: '‹', 0x91: "'", 0x92: "'",
    0x93: '"', 0x94: '"', 0x95: '•', 0x96: '–', 0x97: '—', 0x99: '™', 0x9B: '›',
  };
}

String? _glyphToText(String name) {
  const named = <String, String>{
    'space': ' ', 'period': '.', 'comma': ',', 'hyphen': '-', 'minus': '-', 'colon': ':',
    'semicolon': ';', 'slash': '/', 'backslash': '\\', 'parenleft': '(', 'parenright': ')',
    'bracketleft': '[', 'bracketright': ']', 'braceleft': '{', 'braceright': '}',
    'underscore': '_', 'plus': '+', 'equal': '=', 'less': '<', 'greater': '>',
    'ampersand': '&', 'at': '@', 'asterisk': '*', 'numbersign': '#', 'percent': '%',
    'dollar': r'$', 'exclam': '!', 'question': '?', 'quotesingle': "'", 'quotedbl': '"',
    'quoteright': "'", 'quoteleft': "'", 'quotedblleft': '"', 'quotedblright': '"',
    'endash': '–', 'emdash': '—', 'bullet': '•', 'ellipsis': '…', 'fi': 'fi', 'fl': 'fl',
    'ff': 'ff', 'ffi': 'ffi', 'ffl': 'ffl', 'zero': '0', 'one': '1', 'two': '2',
    'three': '3', 'four': '4', 'five': '5', 'six': '6', 'seven': '7', 'eight': '8',
    'nine': '9', 'asciitilde': '~', 'asciicircum': '^', 'bar': '|', 'grave': '`',
    'degree': '°', 'copyright': '©', 'registered': '®', 'trademark': '™', 'section': '§',
  };
  final hit = named[name];
  if (hit != null) return hit;
  if (name.length == 1) return name;
  final uni = RegExp(r'^uni([0-9A-Fa-f]{4})$').firstMatch(name);
  if (uni != null) return String.fromCharCode(int.parse(uni.group(1)!, radix: 16));
  return null;
}

/// A ToUnicode CMap: which text each character code stands for.
class _CMap {
  final Map<int, String> map;
  final int? codeBytes;
  _CMap(this.map, this.codeBytes);

  static final _hex = RegExp(r'<([0-9A-Fa-f\s]*)>');

  static _CMap parse(String text) {
    final map = <int, String>{};
    int? codeBytes;
    var budget = 60000;

    final sections = RegExp(r'begin(bfchar|bfrange|codespacerange)(.*?)end\1', dotAll: true);
    for (final m in sections.allMatches(text)) {
      final kind = m.group(1);
      final body = m.group(2)!;
      if (kind == 'codespacerange') {
        final h = _hex.allMatches(body).map((x) => x.group(1)!.replaceAll(RegExp(r'\s'), '')).toList();
        if (h.isNotEmpty) codeBytes = (h.first.length / 2).ceil();
        continue;
      }
      if (kind == 'bfchar') {
        final h = _hex.allMatches(body).map((x) => x.group(1)!.replaceAll(RegExp(r'\s'), '')).toList();
        for (var i = 0; i + 1 < h.length && budget-- > 0; i += 2) {
          final src = int.tryParse(h[i], radix: 16);
          final dst = _utf16(h[i + 1]);
          if (src != null && dst != null) map[src] = dst;
          codeBytes ??= (h[i].length / 2).ceil();
        }
      } else {
        // <lo> <hi> <dst>  or  <lo> <hi> [<d1> <d2> ...]
        final rows = RegExp(r'<([0-9A-Fa-f\s]+)>\s*<([0-9A-Fa-f\s]+)>\s*(\[[^\]]*\]|<[0-9A-Fa-f\s]+>)');
        for (final r in rows.allMatches(body)) {
          if (budget <= 0) break;
          final loHex = r.group(1)!.replaceAll(RegExp(r'\s'), '');
          final lo = int.tryParse(loHex, radix: 16);
          final hi = int.tryParse(r.group(2)!.replaceAll(RegExp(r'\s'), ''), radix: 16);
          if (lo == null || hi == null || hi < lo || hi - lo > 0xFFFF) continue;
          codeBytes ??= (loHex.length / 2).ceil();
          final dst = r.group(3)!;
          if (dst.startsWith('[')) {
            final items = _hex.allMatches(dst).map((x) => x.group(1)!.replaceAll(RegExp(r'\s'), '')).toList();
            for (var i = 0; i < items.length && lo + i <= hi && budget-- > 0; i++) {
              final t = _utf16(items[i]);
              if (t != null) map[lo + i] = t;
            }
          } else {
            final base = _hex.firstMatch(dst)!.group(1)!.replaceAll(RegExp(r'\s'), '');
            final baseText = _utf16(base);
            if (baseText == null || baseText.isEmpty) continue;
            final units = baseText.codeUnits;
            for (var c = lo; c <= hi && budget-- > 0; c++) {
              final shifted = List<int>.from(units);
              shifted[shifted.length - 1] = units.last + (c - lo);
              map[c] = String.fromCharCodes(shifted);
            }
          }
        }
      }
    }
    return _CMap(map, codeBytes);
  }

  static String? _utf16(String hex) {
    if (hex.isEmpty || hex.length % 2 != 0) return null;
    final units = <int>[];
    if (hex.length <= 2) {
      final v = int.tryParse(hex, radix: 16);
      return v == null ? null : String.fromCharCode(v);
    }
    for (var i = 0; i + 4 <= hex.length; i += 4) {
      final v = int.tryParse(hex.substring(i, i + 4), radix: 16);
      if (v == null) return null;
      units.add(v);
    }
    return String.fromCharCodes(units);
  }
}

// ------------------------------------------------------------ interpreter

/// A 2D transform as the six numbers PDF uses: [a b c d e f].
class _M {
  final double a, b, c, d, e, f;
  const _M(this.a, this.b, this.c, this.d, this.e, this.f);
  static const identity = _M(1, 0, 0, 1, 0, 0);

  /// This transform applied first, then [n].
  _M then(_M n) => _M(
        a * n.a + b * n.c,
        a * n.b + b * n.d,
        c * n.a + d * n.c,
        c * n.b + d * n.d,
        e * n.a + f * n.c + n.e,
        e * n.b + f * n.d + n.f,
      );
}

/// Reads a page's drawing instructions and collects the text, with line
/// breaks where the text moves down the page.
///
/// Positions are followed through the page transform and the text matrix, so
/// words drawn by different generators (one glyph at a time, one word at a
/// time, one line at a time) all end up on the right line.
class _Interpreter {
  final Map<String, _FontDecoder> fonts;
  _Interpreter(this.fonts);

  final _lines = <String>[];
  final _line = StringBuffer();
  final _ctmStack = <_M>[];
  _M _ctm = _M.identity;
  _M _tm = _M.identity;
  _M _tlm = _M.identity;
  _FontDecoder? _font;
  double _size = 10;
  double _lastY = double.nan;
  double _lastX = 0;
  int _chars = 0;
  bool _freshText = true;

  String result() {
    _flush();
    return _lines.join('\n');
  }

  void _flush() {
    final text = _line.toString();
    _line.clear();
    if (text.trim().isNotEmpty) _lines.add(text);
  }

  void _space() {
    final s = _line.toString();
    if (s.isNotEmpty && !s.endsWith(' ')) _line.write(' ');
  }

  /// Called after the text position changed. [newRun] is true when the move
  /// starts a separate piece of text (a new text object or an absolute
  /// matrix), as opposed to the pen stepping along within one.
  void _moved({required bool newRun}) {
    final total = _tm.then(_ctm);
    final x = total.e;
    final y = total.f;
    final size = _size * _scale(total);
    final dy = (y - _lastY).abs();
    if (_lastY.isNaN || dy < size * 0.4) {
      if (_line.isNotEmpty) {
        if (newRun) {
          _space();
        } else {
          // Chrome-style output steps the pen by each glyph's own width and
          // draws spaces as real glyphs, so only a jump well beyond what was
          // just drawn (a date pushed to the right edge) is a word break.
          final expected = _chars * size * 0.95;
          if ((x - _lastX).abs() > expected + size * 2.5) _space();
        }
      }
    } else {
      _flush();
    }
    _lastX = x;
    _lastY = y;
    _chars = 0;
  }

  static double _scale(_M m) {
    final v = (m.c * m.c + m.d * m.d);
    return v <= 0 ? 1 : (v == 1 ? 1 : _sqrt(v));
  }

  static double _sqrt(double v) {
    var x = v;
    for (var i = 0; i < 12; i++) {
      x = 0.5 * (x + v / x);
    }
    return x;
  }

  void run(Uint8List data) {
    final tokens = _Tokenizer(data);
    final stack = <Object>[];
    var count = 0;
    while (true) {
      final t = tokens.next();
      if (t == null) break;
      if (++count > PdfTextExtractor.maxTokensPerStream) break;
      if (t is _Op) {
        _apply(t.name, stack);
        stack.clear();
      } else {
        stack.add(t);
        if (stack.length > 64) stack.removeAt(0);
      }
    }
  }

  double _num(List<Object> s, int fromEnd) {
    final i = s.length - 1 - fromEnd;
    if (i < 0) return 0;
    final v = s[i];
    return v is num ? v.toDouble() : 0;
  }

  void _apply(String op, List<Object> s) {
    switch (op) {
      case 'q':
        if (_ctmStack.length < 64) _ctmStack.add(_ctm);
      case 'Q':
        if (_ctmStack.isNotEmpty) _ctm = _ctmStack.removeLast();
      case 'cm':
        if (s.length >= 6) {
          _ctm = _M(_num(s, 5), _num(s, 4), _num(s, 3), _num(s, 2), _num(s, 1), _num(s, 0)).then(_ctm);
        }
      case 'BT':
        _tm = _M.identity;
        _tlm = _M.identity;
        _freshText = true;
      case 'ET':
        break;
      case 'Tf':
        if (s.length >= 2 && s[s.length - 2] is _Name) {
          _font = fonts[(s[s.length - 2] as _Name).value];
          final size = _num(s, 0).abs();
          if (size > 0) _size = size;
        }
      case 'Td' || 'TD':
        _tlm = _M(1, 0, 0, 1, _num(s, 1), _num(s, 0)).then(_tlm);
        _tm = _tlm;
        _moved(newRun: _freshText);
        _freshText = false;
      case 'Tm':
        if (s.length >= 6) {
          _tlm = _M(_num(s, 5), _num(s, 4), _num(s, 3), _num(s, 2), _num(s, 1), _num(s, 0));
          _tm = _tlm;
          _moved(newRun: true);
          _freshText = false;
        }
      case 'T*':
        _flush();
        _lastY = double.nan;
      case 'Tj':
        _show(s.isNotEmpty ? s.last : null);
      case "'":
        _flush();
        _lastY = double.nan;
        _show(s.isNotEmpty ? s.last : null);
      case '"':
        _flush();
        _lastY = double.nan;
        _show(s.isNotEmpty ? s.last : null);
      case 'TJ':
        if (s.isNotEmpty && s.last is List) {
          for (final item in (s.last as List)) {
            if (item is Uint8List) {
              _show(item);
            } else if (item is num && item < -200) {
              _space();
            }
          }
        }
    }
  }

  void _show(Object? s) {
    if (s is! Uint8List || _font == null) return;
    final text = _font!.decode(s);
    _chars += text.length;
    _line.write(text);
  }
}

class _Name {
  final String value;
  _Name(this.value);
}

class _Op {
  final String name;
  _Op(this.name);
}

/// A small tokenizer for page content: numbers, strings, names, arrays and
/// operators. Dictionaries and inline images are skipped.
class _Tokenizer {
  final Uint8List _d;
  int _i = 0;
  _Tokenizer(this._d);

  static bool _ws(int c) => c == 0 || c == 9 || c == 10 || c == 12 || c == 13 || c == 32;
  static bool _delim(int c) =>
      c == 0x28 || c == 0x29 || c == 0x3C || c == 0x3E || c == 0x5B || c == 0x5D ||
      c == 0x7B || c == 0x7D || c == 0x2F || c == 0x25;

  Object? next({int depth = 0}) {
    while (_i < _d.length) {
      final c = _d[_i];
      if (_ws(c)) {
        _i++;
      } else if (c == 0x25) {
        while (_i < _d.length && _d[_i] != 10 && _d[_i] != 13) {
          _i++;
        }
      } else {
        break;
      }
    }
    if (_i >= _d.length) return null;
    final c = _d[_i];

    if (c == 0x28) return _literal();
    if (c == 0x3C) {
      if (_i + 1 < _d.length && _d[_i + 1] == 0x3C) {
        _skipDict();
        return next(depth: depth);
      }
      return _hexString();
    }
    if (c == 0x5B) {
      _i++;
      final items = <Object>[];
      while (items.length < 5000) {
        while (_i < _d.length && _ws(_d[_i])) {
          _i++;
        }
        if (_i >= _d.length) break;
        if (_d[_i] == 0x5D) {
          _i++;
          break;
        }
        final item = next(depth: depth + 1);
        if (item == null) break;
        if (item is! _Op) items.add(item);
      }
      return items;
    }
    if (c == 0x5D || c == 0x29 || c == 0x3E || c == 0x7B || c == 0x7D) {
      _i++;
      return next(depth: depth);
    }
    if (c == 0x2F) {
      _i++;
      final start = _i;
      while (_i < _d.length && !_ws(_d[_i]) && !_delim(_d[_i])) {
        _i++;
      }
      return _Name(latin1.decode(_d.sublist(start, _i)));
    }

    final start = _i;
    while (_i < _d.length && !_ws(_d[_i]) && !_delim(_d[_i])) {
      _i++;
    }
    final word = latin1.decode(_d.sublist(start, _i));
    final number = num.tryParse(word);
    if (number != null) return number;
    if (word == 'BI') {
      _skipInlineImage();
      return next(depth: depth);
    }
    return _Op(word);
  }

  Uint8List _literal() {
    _i++; // (
    final out = BytesBuilder();
    var nest = 1;
    while (_i < _d.length) {
      final c = _d[_i++];
      if (c == 0x5C) {
        if (_i >= _d.length) break;
        final e = _d[_i++];
        switch (e) {
          case 0x6E:
            out.addByte(10);
          case 0x72:
            out.addByte(13);
          case 0x74:
            out.addByte(9);
          case 0x62:
            out.addByte(8);
          case 0x66:
            out.addByte(12);
          case 0x0D:
            if (_i < _d.length && _d[_i] == 0x0A) _i++;
          case 0x0A:
            break;
          default:
            if (e >= 0x30 && e <= 0x37) {
              var v = e - 0x30;
              for (var k = 0; k < 2 && _i < _d.length && _d[_i] >= 0x30 && _d[_i] <= 0x37; k++) {
                v = v * 8 + (_d[_i++] - 0x30);
              }
              out.addByte(v & 0xFF);
            } else {
              out.addByte(e);
            }
        }
      } else if (c == 0x28) {
        nest++;
        out.addByte(c);
      } else if (c == 0x29) {
        nest--;
        if (nest == 0) break;
        out.addByte(c);
      } else {
        out.addByte(c);
      }
    }
    return out.toBytes();
  }

  Uint8List _hexString() {
    _i++; // <
    final digits = <int>[];
    while (_i < _d.length && _d[_i] != 0x3E) {
      final c = _d[_i++];
      final v = c >= 0x30 && c <= 0x39
          ? c - 0x30
          : (c | 0x20) >= 0x61 && (c | 0x20) <= 0x66
              ? (c | 0x20) - 0x61 + 10
              : -1;
      if (v >= 0) digits.add(v);
    }
    if (_i < _d.length) _i++; // >
    if (digits.length.isOdd) digits.add(0);
    final out = Uint8List(digits.length ~/ 2);
    for (var k = 0; k < out.length; k++) {
      out[k] = digits[2 * k] * 16 + digits[2 * k + 1];
    }
    return out;
  }

  void _skipDict() {
    var depth = 0;
    while (_i + 1 < _d.length) {
      if (_d[_i] == 0x3C && _d[_i + 1] == 0x3C) {
        depth++;
        _i += 2;
      } else if (_d[_i] == 0x3E && _d[_i + 1] == 0x3E) {
        depth--;
        _i += 2;
        if (depth <= 0) return;
      } else if (_d[_i] == 0x28) {
        _literal();
      } else {
        _i++;
      }
    }
    _i = _d.length;
  }

  void _skipInlineImage() {
    // Skip to the "EI" that ends the image data.
    while (_i + 2 < _d.length) {
      if (_d[_i] == 0x45 && _d[_i + 1] == 0x49 && (_i == 0 || _ws(_d[_i - 1])) && (_i + 2 >= _d.length || _ws(_d[_i + 2]))) {
        _i += 2;
        return;
      }
      _i++;
    }
    _i = _d.length;
  }
}

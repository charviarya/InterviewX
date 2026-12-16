import 'skill_catalog.dart';

/// Cleans extracted text so the parser sees plain lines: one space between
/// words, no control characters, no ligature glyphs.
class TextCleaner {
  TextCleaner._();

  static String clean(String raw, {int maxChars = 60000}) {
    var t = raw
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .replaceAll(' ', ' ')
        .replaceAll('​', '')
        .replaceAll('ﬀ', 'ff')
        .replaceAll('ﬁ', 'fi')
        .replaceAll('ﬂ', 'fl')
        .replaceAll('ﬃ', 'ffi')
        .replaceAll('ﬄ', 'ffl')
        .replaceAll(RegExp(r'[\u0000-\u0008\u000B\u000C\u000E-\u001F\u007F]'), '');
    final lines = <String>[];
    var blank = 0;
    for (final line in t.split('\n')) {
      final c = line.replaceAll(RegExp(r'[ \t]+'), ' ').trim();
      if (c.isEmpty) {
        if (++blank <= 1 && lines.isNotEmpty) lines.add('');
      } else {
        blank = 0;
        lines.add(c);
      }
    }
    t = lines.join('\n').trim();
    return t.length > maxChars ? t.substring(0, maxChars) : t;
  }
}

/// What the parser found. It holds only short extracted entries, never the
/// whole text, and never contact details.
class ParsedResume {
  final List<String> skills;
  final List<String> education;
  final List<String> projects;
  final List<String> experience;
  final List<String> certifications;
  final Set<String> sections;
  final int wordCount;
  final int bulletCount;
  final int quantifiedBullets;
  const ParsedResume({
    required this.skills,
    required this.education,
    required this.projects,
    required this.experience,
    required this.certifications,
    required this.sections,
    required this.wordCount,
    required this.bulletCount,
    required this.quantifiedBullets,
  });
}

class _Matcher {
  final Skill skill;
  final RegExp regex;
  _Matcher(this.skill, this.regex);
}

/// Finds skills from [skillCatalog] in free text.
class SkillFinder {
  SkillFinder._();

  static final List<_Matcher> _matchers = [
    for (final s in skillCatalog) _Matcher(s, _build(s)),
  ];

  static RegExp _build(Skill s) {
    if (s.pattern != null) {
      return RegExp(s.pattern!, caseSensitive: true);
    }
    final names = <String>{s.name, ...s.aliases}.toList()
      ..sort((a, b) => b.length.compareTo(a.length));
    final alternatives = names.map(RegExp.escape).join('|');
    // Not glued to letters, digits, + or # on either side, so "Java" does not
    // match inside "JavaScript" and "SQL" does not match inside "MySQL".
    return RegExp('(?<![A-Za-z0-9+#])(?:$alternatives)(?![A-Za-z0-9+#])',
        caseSensitive: s.caseSensitive);
  }

  /// Skills found in [text], in catalog order.
  static List<String> find(String text) {
    final found = <String>[];
    for (final m in _matchers) {
      if (m.regex.hasMatch(text)) found.add(m.skill.name);
    }
    return found;
  }
}

/// Splits a resume into sections and picks out its entries by rules. It is a
/// best-effort reader: unusual layouts can hide or merge entries, and the
/// report says the result is calculated by rules, not by an AI.
class ResumeParser {
  ResumeParser._();

  static const maxEntryLength = 160;

  static const _headings = <String, String>{
    'summary': 'summary',
    'professional summary': 'summary',
    'career summary': 'summary',
    'profile': 'summary',
    'professional profile': 'summary',
    'objective': 'summary',
    'career objective': 'summary',
    'about me': 'summary',
    'about': 'summary',
    'skills': 'skills',
    'technical skills': 'skills',
    'key skills': 'skills',
    'core skills': 'skills',
    'core competencies': 'skills',
    'technologies': 'skills',
    'tech stack': 'skills',
    'skills & tools': 'skills',
    'skills and tools': 'skills',
    'tools': 'skills',
    'experience': 'experience',
    'work experience': 'experience',
    'professional experience': 'experience',
    'employment': 'experience',
    'employment history': 'experience',
    'work history': 'experience',
    'internship': 'experience',
    'internships': 'experience',
    'internship experience': 'experience',
    'projects': 'projects',
    'academic projects': 'projects',
    'personal projects': 'projects',
    'key projects': 'projects',
    'selected projects': 'projects',
    'project work': 'projects',
    'education': 'education',
    'academic background': 'education',
    'academic qualifications': 'education',
    'qualifications': 'education',
    'education & training': 'education',
    'education and training': 'education',
    'certifications': 'certifications',
    'certificates': 'certifications',
    'licenses': 'certifications',
    'licenses & certifications': 'certifications',
    'licenses and certifications': 'certifications',
    'courses': 'certifications',
    'training': 'certifications',
    'courses & certifications': 'certifications',
    'certifications & courses': 'certifications',
    'achievements': 'other',
    'awards': 'other',
    'honors': 'other',
    'honours': 'other',
    'accomplishments': 'other',
    'extracurricular': 'other',
    'extracurricular activities': 'other',
    'activities': 'other',
    'volunteering': 'other',
    'publications': 'other',
    'interests': 'other',
    'hobbies': 'other',
    'languages': 'other',
    'references': 'other',
  };

  static final _bullet = RegExp(r'^\s*[•▪●◦·‣\-–—*►➢✓]\s*');
  static final _email = RegExp(r'[\w.+-]+@[\w-]+(\.[\w-]+)+');
  static final _phone = RegExp(r'(?:\+?\d[\d\s().-]{7,}\d)');
  static final _month =
      r'(?:jan|feb|mar|apr|may|jun|jul|aug|sep|sept|oct|nov|dec)[a-z]*\.?';
  static final _dateRange = RegExp(
      '(?:$_month\\s+)?(?:19|20)\\d{2}\\s*(?:-|–|—|to)\\s*(?:(?:$_month\\s+)?(?:19|20)\\d{2}|present|current|now|ongoing)',
      caseSensitive: false);
  static final _singleYear = RegExp(r'\b(?:19|20)\d{2}\b');
  static final _degree = RegExp(
      r'\b(?:b\.?\s?tech|b\.?\s?e\b|b\.?\s?sc|b\.?\s?com|b\.?\s?a\b|bca|mca|m\.?\s?tech|m\.?\s?sc|m\.?\s?e\b|mba|m\.?\s?a\b|ph\.?\s?d|bachelor|master|diploma|associate degree|high school|secondary school|senior secondary|hsc|ssc|class\s*(?:x|xii|10|12)|12th|10th|university|college|institute|school of)\b',
      caseSensitive: false);
  static final _role = RegExp(
      r'\b(?:intern|trainee|engineer|developer|analyst|manager|consultant|designer|administrator|architect|lead|associate|specialist|scientist|programmer|executive|officer|coordinator|assistant|tester|qa)\b',
      caseSensitive: false);
  static final _certWord = RegExp(
      r'\b(?:certified|certification|certificate|nanodegree|specialization|az-\d{3}|aws\s+certified|comptia|ccna|ccnp|ceh|cissp|oscp|pmp|scrum master|coursera|udemy|nptel|edx)\b',
      caseSensitive: false);

  static ParsedResume parse(String cleaned) {
    final lines = cleaned.split('\n');
    final sections = <String, List<String>>{};
    String? current;
    for (final raw in lines) {
      final key = _headingKey(raw);
      if (key != null) {
        current = key;
        sections.putIfAbsent(key, () => []);
        continue;
      }
      if (current != null) sections[current]!.add(raw);
    }

    final bullets = lines.where((l) => _bullet.hasMatch(l)).toList();
    // Word-processor bullets are often lost in extraction; treat sentence-like
    // lines inside experience and projects as bullets too.
    var bulletCount = bullets.length;
    var quantified = bullets.where(_hasNumber).length;
    for (final key in const ['experience', 'projects']) {
      for (final l in sections[key] ?? const <String>[]) {
        if (_bullet.hasMatch(l) || l.length < 50 || l.endsWith(':')) continue;
        if (_looksLikeSentence(l)) {
          bulletCount++;
          if (_hasNumber(l)) quantified++;
        }
      }
    }

    return ParsedResume(
      skills: SkillFinder.find(cleaned),
      education: _education(sections['education'], lines),
      projects: _projects(sections['projects']),
      experience: _experience(sections['experience']),
      certifications: _certifications(sections['certifications'], lines),
      sections: sections.keys.where((k) => k != 'other').toSet(),
      wordCount: cleaned.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length,
      bulletCount: bulletCount,
      quantifiedBullets: quantified,
    );
  }

  static String? _headingKey(String line) {
    final t = line.trim();
    if (t.isEmpty || t.length > 40) return null;
    final norm = t
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z& ]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return _headings[norm];
  }

  static bool _hasNumber(String l) => RegExp(r'\d').hasMatch(l);

  static bool _looksLikeSentence(String l) =>
      l.split(' ').length >= 8 || l.endsWith('.');

  /// A phone number needs at least nine digits, so a year range such as
  /// "2018 - 2022" is not mistaken for one.
  static bool _isPhone(Match m) =>
      m.group(0)!.replaceAll(RegExp(r'\D'), '').length >= 9 &&
      !_dateRange.hasMatch(m.group(0)!);

  static bool _contact(String l) =>
      _email.hasMatch(l) || _phone.allMatches(l).any(_isPhone);

  static String _entry(String line) {
    var t = line.replaceFirst(_bullet, '').trim();
    t = t
        .replaceAll(_email, '')
        .replaceAllMapped(_phone, (m) => _isPhone(m) ? '' : m.group(0)!)
        .trim();
    if (t.length > maxEntryLength) t = '${t.substring(0, maxEntryLength - 1)}…';
    return t;
  }

  static List<String> _unique(Iterable<String> items, int max) {
    final seen = <String>{};
    final out = <String>[];
    for (final i in items) {
      final t = i.trim();
      if (t.length < 3) continue;
      if (seen.add(t.toLowerCase())) out.add(t);
      if (out.length >= max) break;
    }
    return out;
  }

  static List<String> _education(List<String>? section, List<String> all) {
    final source = (section != null && section.isNotEmpty) ? section : all;
    return _unique(
      source.where((l) => l.isNotEmpty && !_contact(l) && _degree.hasMatch(l) && l.length <= 200).map(_entry),
      6,
    );
  }

  static List<String> _experience(List<String>? section) {
    if (section == null) return const [];
    final heads = <String>[];
    for (final l in section) {
      if (l.isEmpty || _bullet.hasMatch(l) || _contact(l)) continue;
      if (l.length > 150 || l.endsWith('.')) continue;
      if (_dateRange.hasMatch(l) || (_role.hasMatch(l) && l.split(' ').length <= 16)) {
        heads.add(_entry(l));
      }
    }
    // A role line and its dates are often split over two lines. Keep the
    // role line when the next kept line is only a date range.
    final merged = <String>[];
    for (final h in heads) {
      final onlyDates = _dateRange.hasMatch(h) && h.replaceAll(_dateRange, '').trim().length < 4;
      if (onlyDates && merged.isNotEmpty) {
        merged[merged.length - 1] = '${merged.last} ($h)';
      } else {
        merged.add(h);
      }
    }
    return _unique(merged, 8);
  }

  static final _verbStart = RegExp(
      r'^(?:built|developed|designed|implemented|created|wrote|led|managed|used|trained|reduced|improved|worked|deployed|integrated|analy[sz]ed|automated|optimi[sz]ed|collaborated|presented|fixed|raised|increased|cut|achieved|full stack)\b',
      caseSensitive: false);

  static List<String> _projects(List<String>? section) {
    if (section == null) return const [];
    final titles = <String>[];
    var prevWasTitle = false;
    for (final l in section) {
      if (l.isEmpty) {
        prevWasTitle = false;
        continue;
      }
      final isBullet = _bullet.hasMatch(l);
      // Text extraction often loses bullet marks, so a line is also treated as
      // a description when it reads like a sentence or starts with an action.
      final isBody = isBullet ||
          _contact(l) ||
          l.endsWith('.') ||
          l.split(' ').length > 12 ||
          _verbStart.hasMatch(l);
      if (isBody) {
        prevWasTitle = false;
        continue;
      }
      if (l.length < 3 || l.length > 120) continue;
      if (prevWasTitle) continue; // keep the first of two title-like lines
      // A title line, with any trailing date or tech list trimmed off.
      var title = _entry(l);
      title = title.split(RegExp(r'\s[|–—]\s|\t|:\s')).first.trim();
      title = title
          .replaceAll(_dateRange, '')
          .replaceAll(RegExp('\\s+$_month\\s+(?:19|20)\\d{2}\\s*\$', caseSensitive: false), '')
          .replaceAll(_singleYear, '')
          .trim();
      if (title.length >= 3) {
        titles.add(title);
        prevWasTitle = true;
      }
    }
    if (titles.isEmpty) {
      // No clear titles: fall back to the first line of each bullet group.
      titles.addAll(section.where((l) => _bullet.hasMatch(l)).take(4).map(_entry));
    }
    return _unique(titles, 8);
  }

  static List<String> _certifications(List<String>? section, List<String> all) {
    final out = <String>[];
    if (section != null) {
      for (final l in section) {
        if (l.isEmpty || _contact(l) || l.length > 200) continue;
        out.add(_entry(l));
      }
    }
    for (final l in all) {
      if (_certWord.hasMatch(l) && !_contact(l) && l.length <= 160 && !_headings.containsKey(l.toLowerCase())) {
        out.add(_entry(l));
      }
    }
    return _unique(out, 8);
  }
}

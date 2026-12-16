import '../../generated/protocol.dart';
import 'resume_analyzer.dart';
import 'resume_parser.dart';
import 'skill_catalog.dart';

/// Reads a pasted job description by rules: which skills it asks for (and
/// which are only preferred), what the job involves, how much experience it
/// wants, and, when a resume is chosen, how well the resume matches.
class JobDescriptionAnalyzer {
  JobDescriptionAnalyzer._();

  static const maxLength = 8000;

  static final _bullet = RegExp(r'^\s*[•▪●◦·‣\-–—*►➢✓]\s*');
  static final _requiredHead = RegExp(
      r"(requirements?|required|must have|must-have|qualifications?|what you('|’)?ll bring|what you bring|what we('|’)?re looking for|you have|you should have|skills? (and|&) (experience|qualifications)|essential|minimum)",
      caseSensitive: false);
  static final _preferredHead = RegExp(
      r'(preferred|nice to have|nice-to-have|bonus|good to have|desirable|a plus|plus points|optional|advantageous)',
      caseSensitive: false);
  static final _dutiesHead = RegExp(
      r"(responsibilit|what you('|’)?ll do|what you will do|duties|the role|day to day|day-to-day|your impact|key tasks)",
      caseSensitive: false);
  // Section names that often appear inline in postings that lost their line
  // breaks ("... Requirements: Java ... Nice to have: Kafka ...").
  static const _inlineHeads =
      r"(?:requirements?|required skills|must have|must-have|qualifications?|responsibilit(?:y|ies)|"
      r"what you(?:'|’)?ll (?:do|bring)|what you (?:will do|bring)|nice to have|nice-to-have|"
      r"preferred(?: skills| qualifications)?|bonus(?: points)?|good to have|key tasks|duties)";
  static final _breakBeforeHead = RegExp('(?<=\\S)[ \\t]+(?=$_inlineHeads\\s*:)', caseSensitive: false);
  static final _breakAfterHead = RegExp('($_inlineHeads\\s*:)[ \\t]+(?=\\S)', caseSensitive: false);
  static final _years = RegExp(
      r'(\d{1,2})\s*\+?\s*(?:(?:-|–|to)\s*(\d{1,2})\s*\+?\s*)?(?:years?|yrs?)\b',
      caseSensitive: false);

  static JobDescriptionAnalysis analyze(
    String text, {
    String? targetRole,
    List<String>? resumeSkills,
    String? resumeName,
  }) {
    final cleaned = TextCleaner.clean(text, maxChars: maxLength)
        .replaceAll(_breakBeforeHead, '\n')
        .replaceAllMapped(_breakAfterHead, (m) => '${m[1]}\n');
    final lines = cleaned.split('\n').map((l) => l.trim()).where((l) => l.isNotEmpty).toList();

    final required = <String>[];
    final preferred = <String>[];
    final duties = <String>[];
    var mode = 'required';
    var sawHeading = false;

    void add(List<String> into, Iterable<String> skills) {
      for (final s in skills) {
        if (!into.contains(s)) into.add(s);
      }
    }

    for (final line in lines) {
      final isHeading = line.length <= 60 &&
          !_bullet.hasMatch(line) &&
          (line.endsWith(':') || line == line.toUpperCase() || line.split(' ').length <= 5);
      if (isHeading) {
        if (_preferredHead.hasMatch(line)) {
          mode = 'preferred';
          sawHeading = true;
          continue;
        }
        if (_dutiesHead.hasMatch(line)) {
          mode = 'duties';
          sawHeading = true;
          continue;
        }
        if (_requiredHead.hasMatch(line)) {
          mode = 'required';
          sawHeading = true;
          continue;
        }
      }
      final skills = SkillFinder.find(line);
      final inlinePreferred = _preferredHead.hasMatch(line);
      if (mode == 'duties' && !inlinePreferred) {
        if (line.length >= 15) duties.add(_clip(line.replaceFirst(_bullet, '')));
        // Skills named in duties still count as things the job uses.
        add(required, skills);
      } else if (mode == 'preferred' || inlinePreferred) {
        add(preferred, skills);
      } else {
        add(required, skills);
      }
    }
    // A skill that is both required and preferred is required.
    preferred.removeWhere(required.contains);

    final yearsRequired = _yearsRequired(lines);
    final level = _levelGuess(cleaned, yearsRequired);
    final role = _roleGuess(lines, required, targetRole);

    final subjects = _subjects([...required, ...preferred]);

    // ---- resume comparison
    var matched = <String>[];
    var missing = <String>[];
    int? score;
    final notes = <String>[
      'Worked out by rules from the text you pasted. It is not written by an AI.',
    ];
    if (resumeSkills != null) {
      final have = resumeSkills.toSet();
      matched = required.where(have.contains).toList();
      missing = required.where((s) => !have.contains(s)).toList();
      if (required.isNotEmpty) {
        score = (matched.length * 100 / required.length).round();
      }
      final prefMissing = preferred.where((s) => !have.contains(s)).length;
      if (prefMissing > 0) {
        notes.add('$prefMissing preferred skill${prefMissing == 1 ? '' : 's'} are also missing from the resume.');
      }
    }
    if (required.isEmpty && preferred.isEmpty) {
      notes.add('No skills from the app\'s skill list were found in this text. Paste the full description, including the requirements.');
    }
    if (!sawHeading && required.isNotEmpty) {
      notes.add('No "required" or "preferred" headings were found, so every skill is treated as required.');
    }

    final analysis = JobDescriptionAnalysis(
      roleGuess: role,
      experienceLevelGuess: level,
      yearsRequired: yearsRequired,
      requiredSkills: required,
      preferredSkills: preferred,
      responsibilities: duties.take(8).toList(),
      suggestedSubjects: subjects,
      suggestedQuestions: const [],
      resumeName: resumeName,
      matchedSkills: matched,
      missingSkills: missing,
      matchScore: score,
      source: ContentSource.computed,
      notes: notes,
    );
    return analysis.copyWith(
      suggestedQuestions: [for (final q in questions(analysis, max: 8)) q.text],
    );
  }

  /// Questions built from the job description by fixed templates.
  static List<TemplateQuestion> questions(JobDescriptionAnalysis a, {int max = 10}) {
    final out = <TemplateQuestion>[];
    for (final s in a.requiredSkills.take(5)) {
      out.add(TemplateQuestion(
        'This role asks for $s. Describe a time you used it to solve a real problem, and what you would do differently now.',
        QuestionCategory.technical,
        s,
      ));
    }
    for (final d in a.responsibilities.take(2)) {
      out.add(TemplateQuestion(
        'One part of this job is: "${_clip(d, 100)}". How would you approach it in your first month?',
        QuestionCategory.behavioral,
        'Responsibilities',
      ));
    }
    if (a.yearsRequired != null && a.yearsRequired! >= 1) {
      out.add(TemplateQuestion(
        'The job asks for about ${a.yearsRequired} year${a.yearsRequired == 1 ? '' : 's'} of experience. Which of your projects or roles best shows you can work at that level, and why?',
        QuestionCategory.hr,
        'Experience',
      ));
    }
    for (final s in a.missingSkills.take(2)) {
      out.add(TemplateQuestion(
        'The job requires $s and it does not appear on your resume. What related experience do you have, and how would you get up to speed quickly?',
        QuestionCategory.behavioral,
        'Skill gaps',
      ));
    }
    return out.take(max).toList();
  }

  static String _clip(String s, [int max = 160]) {
    final t = s.replaceAll(RegExp(r'\s+'), ' ').trim();
    return t.length <= max ? t : '${t.substring(0, max - 1)}…';
  }

  static int? _yearsRequired(List<String> lines) {
    int? best;
    for (final l in lines) {
      if (!l.toLowerCase().contains('experience')) continue;
      for (final m in _years.allMatches(l)) {
        final y = int.parse(m.group(1)!);
        if (y > 30) continue;
        if (best == null || y < best) best = y;
      }
    }
    return best;
  }

  static ExperienceLevel? _levelGuess(String text, int? years) {
    final t = text.toLowerCase();
    if (years != null) {
      if (years <= 2) {
        return years == 0 && RegExp(r'fresher|graduate|entry.level|intern').hasMatch(t)
            ? ExperienceLevel.fresher
            : ExperienceLevel.years0to2;
      }
      return years < 5 ? ExperienceLevel.years2to5 : ExperienceLevel.years5plus;
    }
    if (RegExp(r'\bintern(ship)?\b').hasMatch(t) && !t.contains('senior')) return ExperienceLevel.student;
    if (RegExp(r'fresher|fresh graduate|new grad|entry.level|campus').hasMatch(t)) return ExperienceLevel.fresher;
    if (RegExp(r'\b(senior|lead|principal|staff)\b').hasMatch(t)) return ExperienceLevel.years5plus;
    return null;
  }

  static String? _roleGuess(List<String> lines, List<String> required, String? targetRole) {
    for (final l in lines.take(6)) {
      if (l.length > 90) continue;
      final p = profileForRole(l.replaceFirst(RegExp(r'^(job title|position|role)\s*[:\-]\s*', caseSensitive: false), ''));
      if (p != null) return p.role;
    }
    final fromTarget = profileForRole(targetRole);
    if (fromTarget != null && required.isEmpty) return fromTarget.role;
    // Otherwise the role whose needs the required skills cover best.
    RoleFit? best;
    for (final p in roleProfiles) {
      final f = ResumeAnalyzer.fit(required, p);
      if (best == null || f.score > best.score) best = f;
    }
    if (best != null && best.score >= 40) return best.role;
    return fromTarget?.role;
  }

  static List<String> _subjects(List<String> skills) {
    final counts = <String, int>{};
    for (final s in skills) {
      final subject = skillSubjects[s];
      if (subject != null) counts[subject] = (counts[subject] ?? 0) + 1;
    }
    final ordered = counts.keys.toList()
      ..sort((a, b) => counts[b]!.compareTo(counts[a]!));
    return ordered.take(5).toList();
  }
}

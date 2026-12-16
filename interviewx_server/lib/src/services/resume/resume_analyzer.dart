import '../../generated/protocol.dart';
import 'resume_parser.dart';
import 'skill_catalog.dart';

/// How well a set of skills covers what a role usually needs.
class RoleFit {
  final String role;
  final int score; // 0-100
  final List<String> metCore;
  final List<String> missingCore;
  final List<String> missingSupporting;
  const RoleFit(this.role, this.score, this.metCore, this.missingCore, this.missingSupporting);
}

/// A question built by rules from a resume or job description, with its category.
class TemplateQuestion {
  final String text;
  final QuestionCategory category;
  final String topic;
  const TemplateQuestion(this.text, this.category, this.topic);
}

/// Everything the rule-based analysis produces, before it is stored.
class ComputedAnalysis {
  final String summary;
  final List<String> strengths;
  final List<String> improvements;
  final List<String> missingSkills;
  final List<TemplateQuestion> questions;
  final int? relevance;
  const ComputedAnalysis({
    required this.summary,
    required this.strengths,
    required this.improvements,
    required this.missingSkills,
    required this.questions,
    required this.relevance,
  });
}

/// Rule-based resume analysis. The same input always gives the same output,
/// and every sentence it writes can be traced to something in the resume or to
/// a rule, which is why the report labels it "calculated" and not "AI".
class ResumeAnalyzer {
  ResumeAnalyzer._();

  static bool _has(Set<String> skills, SkillNeed need) =>
      need.anyOf.any((s) => skills.contains(s));

  /// Coverage of [profile]'s needs by [skills]: core needs count 70%,
  /// supporting needs 30%.
  static RoleFit fit(List<String> skills, RoleProfile profile) {
    final set = skills.toSet();
    final metCore = <String>[];
    final missingCore = <String>[];
    for (final n in profile.core) {
      (_has(set, n) ? metCore : missingCore).add(n.label);
    }
    final missingSupporting = <String>[];
    var supportingMet = 0;
    for (final n in profile.supporting) {
      if (_has(set, n)) {
        supportingMet++;
      } else {
        missingSupporting.add(n.label);
      }
    }
    final core = profile.core.isEmpty ? 1.0 : metCore.length / profile.core.length;
    final supporting = profile.supporting.isEmpty ? 1.0 : supportingMet / profile.supporting.length;
    final score = (core * 70 + supporting * 30).round().clamp(0, 100);
    return RoleFit(profile.role, score, metCore, missingCore, missingSupporting);
  }

  static ComputedAnalysis analyze(ParsedResume r, String? targetRole) {
    final profile = profileForRole(targetRole);
    final roleFit = profile == null ? null : fit(r.skills, profile);

    final categories = <String>{
      for (final s in r.skills) skillCatalog.firstWhere((c) => c.name == s).category,
    };

    // ---- summary
    final parts = <String>[
      '${r.skills.length} recognised skill${r.skills.length == 1 ? '' : 's'}'
          '${categories.length > 1 ? ' across ${categories.length} areas' : ''}',
      if (r.projects.isNotEmpty) '${r.projects.length} project${r.projects.length == 1 ? '' : 's'}',
      if (r.experience.isNotEmpty) '${r.experience.length} experience entr${r.experience.length == 1 ? 'y' : 'ies'}',
      if (r.education.isNotEmpty) '${r.education.length} education entr${r.education.length == 1 ? 'y' : 'ies'}',
      if (r.certifications.isNotEmpty)
        '${r.certifications.length} certification${r.certifications.length == 1 ? '' : 's'}',
    ];
    final fitText = roleFit == null
        ? (targetRole == null || targetRole.trim().isEmpty
            ? ''
            : ' There is no skill profile for "$targetRole", so no role match score was calculated.')
        : ' Against what a ${roleFit.role} usually needs it scores ${roleFit.score} out of 100.';
    final summary =
        'Calculated by rules, not written by an AI. This resume has ${_join(parts)}.$fitText';

    // ---- strengths
    final strengths = <String>[];
    if (roleFit != null && roleFit.metCore.isNotEmpty) {
      final total = roleFit.metCore.length + roleFit.missingCore.length;
      if (roleFit.score >= 55) {
        strengths.add('Covers ${roleFit.metCore.length} of $total core needs of a ${roleFit.role}.');
      }
    }
    if (r.skills.length >= 8) {
      strengths.add('Lists ${r.skills.length} recognised skills, including ${_join(r.skills.take(5).toList())}.');
    }
    if (r.projects.length >= 2) {
      strengths.add('Shows hands-on work: ${r.projects.length} projects are listed.');
    }
    if (r.experience.isNotEmpty) {
      strengths.add('Includes ${r.experience.length} experience entr${r.experience.length == 1 ? 'y' : 'ies'}, which gives interviewers something concrete to ask about.');
    }
    if (r.certifications.isNotEmpty) {
      strengths.add('Lists ${r.certifications.length} certification${r.certifications.length == 1 ? '' : 's'} or course${r.certifications.length == 1 ? '' : 's'}.');
    }
    if (r.quantifiedBullets >= 3) {
      strengths.add('${r.quantifiedBullets} bullet points include numbers, which makes results easier to judge.');
    }
    if (strengths.isEmpty) {
      strengths.add('No clear strengths could be detected automatically. See the improvements below.');
    }

    // ---- improvements
    final improvements = <String>[];
    if (r.wordCount < 150) {
      improvements.add('The resume is very short (${r.wordCount} words). Add detail about what you built and achieved.');
    } else if (r.wordCount > 1100) {
      improvements.add('The resume is long (${r.wordCount} words). One or two pages is easier to scan.');
    }
    if (!r.sections.contains('skills') && r.skills.length < 4) {
      improvements.add('No skills section was found. A short, grouped skills list helps recruiters and screening tools.');
    }
    if (r.skills.length < 5) {
      improvements.add('Only ${r.skills.length} recognised skill${r.skills.length == 1 ? '' : 's'} found. List the tools and languages you have actually used.');
    }
    if (r.projects.isEmpty) {
      improvements.add('No projects were found. Projects are the main way to show skills when you have little work experience.');
    }
    if (r.experience.isEmpty) {
      improvements.add('No work experience was found. Internships, freelance work and open-source contributions all count.');
    }
    if (r.education.isEmpty) {
      improvements.add('No education entry was found. Add your degree, institution and years.');
    }
    if (r.bulletCount >= 4 && r.quantifiedBullets / r.bulletCount < 0.2) {
      improvements.add('Few bullet points include numbers. Add results such as "cut load time by 30%" or "served 5,000 users".');
    }
    if (!r.sections.contains('summary') && r.wordCount >= 150) {
      improvements.add('Consider a two or three line summary at the top that names your target role and strongest skills.');
    }
    if (roleFit != null && roleFit.missingCore.isNotEmpty) {
      improvements.add('For a ${roleFit.role}, these core skills were not found: ${_join(roleFit.missingCore.take(4).toList())}.');
    }
    if (profile == null && targetRole != null && targetRole.trim().isNotEmpty) {
      improvements.add('Pick one of the listed roles, or paste a job description, to see which skills you are missing.');
    }

    final missing = <String>[
      if (roleFit != null) ...roleFit.missingCore,
      if (roleFit != null) ...roleFit.missingSupporting,
    ].take(8).toList();

    return ComputedAnalysis(
      summary: summary,
      strengths: strengths,
      improvements: improvements,
      missingSkills: missing,
      questions: ResumeQuestionBuilder.build(r, roleFit),
      relevance: roleFit?.score,
    );
  }

  static String _join(List<String> items) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items.first;
    if (items.length == 2) return '${items[0]} and ${items[1]}';
    return '${items.sublist(0, items.length - 1).join(', ')} and ${items.last}';
  }
}

/// Turns what is on a resume into interview questions, by fixed templates.
/// Each question quotes something the resume says, so it is clearly about
/// this candidate, and each is labelled as built by the app, not by an AI.
class ResumeQuestionBuilder {
  ResumeQuestionBuilder._();

  static String _short(String s, [int max = 90]) {
    final t = s.replaceAll(RegExp(r'\s+'), ' ').trim();
    return t.length <= max ? t : '${t.substring(0, max - 1)}…';
  }

  static List<TemplateQuestion> build(ParsedResume r, RoleFit? fit, {int max = 14}) {
    final out = <TemplateQuestion>[];

    // Projects first: they are the best thing to talk about.
    for (final p in r.projects.take(3)) {
      out.add(TemplateQuestion(
        'Walk me through your project "${_short(p, 70)}": what problem it solved, what you built yourself, and the biggest technical trade-off you made.',
        QuestionCategory.technical,
        'Projects',
      ));
    }

    // Skills the role cares about, otherwise the first listed.
    final preferred = <String>[];
    if (fit != null) {
      final profile = profileForRole(fit.role)!;
      for (final need in [...profile.core, ...profile.supporting]) {
        for (final s in need.anyOf) {
          if (r.skills.contains(s) && !preferred.contains(s)) preferred.add(s);
        }
      }
    }
    for (final s in r.skills) {
      if (!preferred.contains(s)) preferred.add(s);
    }
    for (final s in preferred.take(4)) {
      out.add(TemplateQuestion(
        'Your resume lists $s. Describe the most complex thing you have built or solved with it, and one thing you would do differently now.',
        QuestionCategory.technical,
        s,
      ));
    }

    for (final e in r.experience.take(2)) {
      out.add(TemplateQuestion(
        'Tell me about a difficult situation you faced in this role: "${_short(e, 80)}". What was the situation, what did you do, and what was the result?',
        QuestionCategory.behavioral,
        'Experience',
      ));
    }

    for (final c in r.certifications.take(2)) {
      out.add(TemplateQuestion(
        'You list "${_short(c, 70)}". What did you learn from it, and where have you used it since?',
        QuestionCategory.technical,
        'Certifications',
      ));
    }

    if (r.education.isNotEmpty) {
      out.add(TemplateQuestion(
        'Which course or project from "${_short(r.education.first, 70)}" prepared you best for ${fit != null ? 'a ${fit.role} role' : 'the work you want to do'}, and why?',
        QuestionCategory.hr,
        'Education',
      ));
    }

    if (fit != null) {
      for (final gap in fit.missingCore.take(2)) {
        out.add(TemplateQuestion(
          'A ${fit.role} usually needs ${_lower(gap)}, which I could not find on your resume. What related experience do you have, and how would you close that gap in your first three months?',
          QuestionCategory.behavioral,
          'Skill gaps',
        ));
      }
    }

    return out.take(max).toList();
  }

  static String _lower(String s) =>
      s.isEmpty ? s : '${s[0].toLowerCase()}${s.substring(1)}';
}

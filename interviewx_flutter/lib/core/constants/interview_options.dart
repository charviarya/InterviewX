import 'package:interviewx_client/interviewx_client.dart';

/// Options offered on the Start Interview page. The server holds the same
/// limits and re-checks them; these constants keep the form in step with it.
const technicalSubjects = <String>[
  'C Programming',
  'C++',
  'Java',
  'Python',
  'JavaScript',
  'Data Structures and Algorithms',
  'DBMS',
  'Operating Systems',
  'Computer Networks',
  'OOP',
  'Web Development',
  'Cybersecurity',
  'Cloud Computing',
  'SQL',
];

const interviewDurations = <int>[10, 20, 30, 45];
const questionPresets = <int>[5, 10, 15];
const maxQuestionCount = 30;
const minSecondsPerQuestion = 40;
const maxJobDescriptionLength = 8000;

/// Most questions that still leave a sensible amount of time per question.
int maxQuestionsForDuration(int minutes) =>
    (minutes * 60 ~/ minSecondsPerQuestion).clamp(1, maxQuestionCount);

/// Subject choices only affect technical questions, so they are shown for the
/// interview types that include them.
bool interviewTypeUsesSubjects(InterviewType type) =>
    type == InterviewType.technical || type == InterviewType.mixed;

extension AnswerModeLabel on AnswerMode {
  String get label => switch (this) {
        AnswerMode.text => 'Text',
        AnswerMode.voice => 'Voice',
        AnswerMode.both => 'Both',
      };
}

extension ContentSourceLabel on ContentSource {
  String get label => switch (this) {
        ContentSource.ai => 'AI generated',
        ContentSource.questionBank => 'Question bank',
        ContentSource.demo => 'Demo data',
        ContentSource.computed => 'Calculated',
      };
}

extension QuestionCategoryLabel on QuestionCategory {
  String get label => switch (this) {
        QuestionCategory.hr => 'HR',
        QuestionCategory.technical => 'Technical',
        QuestionCategory.coding => 'Coding',
        QuestionCategory.behavioral => 'Behavioral',
        QuestionCategory.aptitude => 'Aptitude',
      };
}

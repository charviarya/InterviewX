import 'package:interviewx_client/interviewx_client.dart';

/// Target job roles offered across the app. "Custom Role" lets users type one.
const jobRoles = <String>[
  'Software Developer',
  'Frontend Developer',
  'Backend Developer',
  'Full Stack Developer',
  'Data Analyst',
  'Cybersecurity Analyst',
  'Cloud Engineer',
  'UI/UX Designer',
  'Business Analyst',
];
const customRoleLabel = 'Custom Role';

extension ExperienceLevelLabel on ExperienceLevel {
  String get label => switch (this) {
        ExperienceLevel.student => 'Student',
        ExperienceLevel.fresher => 'Fresher',
        ExperienceLevel.years0to2 => '0–2 Years',
        ExperienceLevel.years2to5 => '2–5 Years',
        ExperienceLevel.years5plus => '5+ Years',
      };
}

extension DifficultyLabel on Difficulty {
  String get label => switch (this) {
        Difficulty.beginner => 'Beginner',
        Difficulty.intermediate => 'Intermediate',
        Difficulty.advanced => 'Advanced',
      };
}

extension InterviewTypeLabel on InterviewType {
  String get label => switch (this) {
        InterviewType.hr => 'HR',
        InterviewType.technical => 'Technical',
        InterviewType.coding => 'Coding',
        InterviewType.behavioral => 'Behavioral',
        InterviewType.mixed => 'Mixed',
      };
}

extension SessionStatusLabel on SessionStatus {
  String get label => switch (this) {
        SessionStatus.inProgress => 'In progress',
        SessionStatus.paused => 'Paused',
        SessionStatus.completed => 'Completed',
        SessionStatus.abandoned => 'Ended early',
      };
}

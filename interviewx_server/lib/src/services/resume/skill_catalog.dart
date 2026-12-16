/// The skills the app can recognise in a resume or job description, and what
/// each job role usually needs. This is a fixed list: it finds the skills it
/// knows about and nothing else, and it says so in the report.
library;

class Skill {
  final String name;
  final String category;

  /// Extra spellings. The name itself is always matched.
  final List<String> aliases;

  /// Match capitalisation exactly, for words that are also ordinary English
  /// ("Swift", "Spring", "Express", "Rust", "Ruby").
  final bool caseSensitive;

  /// A hand-written pattern, for names like "C" that need context to avoid
  /// matching a stray letter.
  final String? pattern;

  const Skill(this.name, this.category,
      {this.aliases = const [], this.caseSensitive = false, this.pattern});
}

const catLanguages = 'Languages';
const catFrontend = 'Frontend';
const catBackend = 'Backend';
const catData = 'Databases';
const catCloud = 'Cloud and DevOps';
const catAnalytics = 'Data and AI';
const catSecurity = 'Security';
const catPractice = 'Tools and practices';
const catDesign = 'Design';
const catBusiness = 'Business analysis';

const skillCatalog = <Skill>[
  // Languages
  Skill('C', catLanguages,
      pattern: r'(?:\bC programming\b|\bC language\b|(?<![A-Za-z0-9+#.])C(?=\s*[,/|;•]\s*[A-Za-z+#])|(?<=[,/|;•]\s)C(?![A-Za-z0-9+#&]))'),
  Skill('C++', catLanguages, aliases: ['Cpp']),
  Skill('C#', catLanguages, aliases: ['CSharp']),
  Skill('Java', catLanguages),
  Skill('Python', catLanguages),
  Skill('JavaScript', catLanguages, aliases: ['JS', 'ECMAScript', 'ES6']),
  Skill('TypeScript', catLanguages, aliases: ['TS']),
  Skill('Go', catLanguages, pattern: r'\b(?:Golang|Go language|Go programming)\b'),
  Skill('Rust', catLanguages, caseSensitive: true),
  Skill('Kotlin', catLanguages),
  Skill('Swift', catLanguages, caseSensitive: true),
  Skill('PHP', catLanguages),
  Skill('Ruby', catLanguages, caseSensitive: true),
  Skill('Scala', catLanguages),
  Skill('Dart', catLanguages),
  Skill('R', catLanguages, aliases: ['R programming', 'RStudio'], pattern: r'(?:\bR programming\b|\bRStudio\b|(?<![A-Za-z0-9+#.&])R(?=\s*[,/|;•]\s*[A-Za-z+#])|(?<=[,/|;•]\s)R(?![A-Za-z0-9+#&]))'),
  Skill('MATLAB', catLanguages),
  Skill('Bash', catLanguages, aliases: ['Shell scripting', 'Shell script']),
  Skill('PowerShell', catLanguages),
  Skill('SQL', catLanguages, aliases: ['T-SQL', 'PL/SQL']),
  Skill('HTML', catLanguages, aliases: ['HTML5']),
  Skill('CSS', catLanguages, aliases: ['CSS3']),
  Skill('Assembly', catLanguages, caseSensitive: true),

  // Frontend
  Skill('React', catFrontend, aliases: ['React.js', 'ReactJS']),
  Skill('Angular', catFrontend, aliases: ['AngularJS']),
  Skill('Vue', catFrontend, aliases: ['Vue.js', 'VueJS']),
  Skill('Next.js', catFrontend, aliases: ['NextJS']),
  Skill('Redux', catFrontend),
  Skill('Flutter', catFrontend),
  Skill('React Native', catFrontend),
  Skill('Tailwind CSS', catFrontend, aliases: ['Tailwind']),
  Skill('Bootstrap', catFrontend),
  Skill('jQuery', catFrontend),
  Skill('Sass', catFrontend, aliases: ['SCSS']),
  Skill('Webpack', catFrontend, aliases: ['Vite']),
  Skill('Material UI', catFrontend, aliases: ['MUI']),

  // Backend
  Skill('Node.js', catBackend, aliases: ['NodeJS']),
  Skill('Express', catBackend, aliases: ['Express.js', 'ExpressJS'], caseSensitive: true),
  Skill('Django', catBackend),
  Skill('Flask', catBackend),
  Skill('FastAPI', catBackend),
  Skill('Spring Boot', catBackend, aliases: ['SpringBoot', 'Spring Framework', 'Spring'], caseSensitive: true),
  Skill('.NET', catBackend, aliases: ['ASP.NET', 'dotnet']),
  Skill('Laravel', catBackend),
  Skill('Ruby on Rails', catBackend, aliases: ['Rails']),
  Skill('GraphQL', catBackend),
  Skill('REST APIs', catBackend, aliases: ['RESTful', 'REST API', 'RESTful APIs']),
  Skill('gRPC', catBackend),
  Skill('Microservices', catBackend, aliases: ['Microservice']),
  Skill('Serverpod', catBackend),

  // Databases
  Skill('MySQL', catData),
  Skill('PostgreSQL', catData, aliases: ['Postgres']),
  Skill('MongoDB', catData),
  Skill('Redis', catData),
  Skill('SQLite', catData),
  Skill('Oracle', catData, aliases: ['Oracle DB'], caseSensitive: true),
  Skill('SQL Server', catData, aliases: ['MSSQL']),
  Skill('NoSQL', catData),
  Skill('Firebase', catData),
  Skill('DynamoDB', catData),
  Skill('Elasticsearch', catData),
  Skill('Cassandra', catData),
  Skill('DBMS', catData, aliases: ['Database Management Systems', 'Database Design']),

  // Cloud and DevOps
  Skill('AWS', catCloud, aliases: ['Amazon Web Services', 'EC2', 'S3']),
  Skill('Azure', catCloud, aliases: ['Microsoft Azure']),
  Skill('GCP', catCloud, aliases: ['Google Cloud']),
  Skill('Docker', catCloud),
  Skill('Kubernetes', catCloud, aliases: ['K8s']),
  Skill('Terraform', catCloud),
  Skill('Ansible', catCloud),
  Skill('Jenkins', catCloud),
  Skill('CI/CD', catCloud, aliases: ['Continuous Integration', 'Continuous Delivery', 'Continuous Deployment']),
  Skill('GitHub Actions', catCloud),
  Skill('GitLab CI', catCloud),
  Skill('Linux', catCloud, aliases: ['Ubuntu', 'Unix']),
  Skill('Nginx', catCloud),
  Skill('Helm', catCloud),
  Skill('Prometheus', catCloud),
  Skill('Grafana', catCloud),
  Skill('Serverless', catCloud, aliases: ['AWS Lambda']),
  Skill('Cloud Computing', catCloud),

  // Data and AI
  Skill('Pandas', catAnalytics),
  Skill('NumPy', catAnalytics),
  Skill('Scikit-learn', catAnalytics, aliases: ['sklearn']),
  Skill('TensorFlow', catAnalytics),
  Skill('PyTorch', catAnalytics),
  Skill('Machine Learning', catAnalytics),
  Skill('Deep Learning', catAnalytics),
  Skill('NLP', catAnalytics, aliases: ['Natural Language Processing']),
  Skill('Data Analysis', catAnalytics, aliases: ['Data Analytics']),
  Skill('Data Visualization', catAnalytics, aliases: ['Data Visualisation']),
  Skill('Tableau', catAnalytics),
  Skill('Power BI', catAnalytics, aliases: ['PowerBI']),
  Skill('Excel', catAnalytics, aliases: ['Microsoft Excel', 'Advanced Excel'], caseSensitive: true),
  Skill('Spark', catAnalytics, aliases: ['Apache Spark', 'PySpark'], caseSensitive: true),
  Skill('Hadoop', catAnalytics),
  Skill('Kafka', catAnalytics, aliases: ['Apache Kafka']),
  Skill('Airflow', catAnalytics, aliases: ['Apache Airflow']),
  Skill('ETL', catAnalytics),
  Skill('Statistics', catAnalytics, aliases: ['Statistical Analysis']),
  Skill('Jupyter', catAnalytics),

  // Security
  Skill('Cybersecurity', catSecurity, aliases: ['Cyber Security', 'Information Security', 'InfoSec']),
  Skill('Network Security', catSecurity),
  Skill('Penetration Testing', catSecurity, aliases: ['Pentesting', 'Pen Testing', 'Ethical Hacking']),
  Skill('Wireshark', catSecurity),
  Skill('Nmap', catSecurity),
  Skill('Metasploit', catSecurity),
  Skill('Burp Suite', catSecurity),
  Skill('SIEM', catSecurity),
  Skill('Splunk', catSecurity),
  Skill('OWASP', catSecurity),
  Skill('Cryptography', catSecurity, aliases: ['Encryption']),
  Skill('Firewalls', catSecurity, aliases: ['Firewall']),
  Skill('Incident Response', catSecurity),
  Skill('Vulnerability Assessment', catSecurity, aliases: ['Vulnerability Management', 'Vulnerability Scanning']),
  Skill('IAM', catSecurity, aliases: ['Identity and Access Management']),

  // Tools and practices
  Skill('Git', catPractice),
  Skill('GitHub', catPractice),
  Skill('GitLab', catPractice),
  Skill('Jira', catPractice),
  Skill('Agile', catPractice),
  Skill('Scrum', catPractice),
  Skill('Postman', catPractice),
  Skill('JUnit', catPractice),
  Skill('Jest', catPractice),
  Skill('Selenium', catPractice),
  Skill('Cypress', catPractice),
  Skill('Unit Testing', catPractice, aliases: ['Unit Tests', 'Test Automation', 'Integration Testing']),
  Skill('TDD', catPractice, aliases: ['Test-Driven Development']),
  Skill('Design Patterns', catPractice),
  Skill('OOP', catPractice, aliases: ['Object-Oriented Programming', 'Object Oriented Programming', 'Object-Oriented Design']),
  Skill('Data Structures', catPractice, aliases: ['Data Structures and Algorithms', 'DSA']),
  Skill('Algorithms', catPractice, aliases: ['Algorithm Design']),
  Skill('System Design', catPractice),
  Skill('Operating Systems', catPractice),
  Skill('Computer Networks', catPractice, aliases: ['TCP/IP', 'Computer Networking']),
  Skill('Multithreading', catPractice, aliases: ['Concurrency']),

  // Design
  Skill('Figma', catDesign),
  Skill('Adobe XD', catDesign),
  Skill('Sketch', catDesign, caseSensitive: true),
  Skill('Photoshop', catDesign, aliases: ['Adobe Photoshop']),
  Skill('Illustrator', catDesign, aliases: ['Adobe Illustrator']),
  Skill('Wireframing', catDesign, aliases: ['Wireframes']),
  Skill('Prototyping', catDesign, aliases: ['Prototypes']),
  Skill('User Research', catDesign),
  Skill('UX Design', catDesign, aliases: ['UX', 'User Experience']),
  Skill('UI Design', catDesign, aliases: ['User Interface Design']),
  Skill('Design Systems', catDesign, aliases: ['Design System']),
  Skill('Usability Testing', catDesign),
  Skill('Accessibility', catDesign, aliases: ['WCAG']),

  // Business analysis
  Skill('Business Analysis', catBusiness, aliases: ['Business Analyst']),
  Skill('Requirements Gathering', catBusiness, aliases: ['Requirement Gathering', 'Requirements Analysis', 'Requirements Elicitation']),
  Skill('Stakeholder Management', catBusiness, aliases: ['Stakeholder Engagement']),
  Skill('User Stories', catBusiness, aliases: ['User Story']),
  Skill('UML', catBusiness),
  Skill('BPMN', catBusiness),
  Skill('Process Mapping', catBusiness, aliases: ['Process Modelling', 'Process Modeling']),
  ];

/// One thing a role expects: any one of [anyOf] meets it.
class SkillNeed {
  /// How the need is described in a report, for example
  /// "A frontend framework (React, Angular or Vue)".
  final String label;
  final List<String> anyOf;
  const SkillNeed(this.label, this.anyOf);
}

class RoleProfile {
  final String role;
  final List<SkillNeed> core;
  final List<SkillNeed> supporting;
  const RoleProfile(this.role, this.core, this.supporting);
}

SkillNeed _one(String skill) => SkillNeed(skill, [skill]);

const _anyLanguage = SkillNeed('A programming language (Java, Python, C++, C#, JavaScript or Go)',
    ['Java', 'Python', 'C++', 'C#', 'JavaScript', 'TypeScript', 'Go', 'Kotlin']);
const _frontendFramework = SkillNeed(
    'A frontend framework (React, Angular or Vue)', ['React', 'Angular', 'Vue', 'Next.js', 'Flutter', 'React Native']);
const _backendLanguage = SkillNeed('A backend language or framework (Java, Python, Node.js, C#, Go)',
    ['Java', 'Python', 'Node.js', 'C#', 'Go', 'PHP', 'Ruby', '.NET', 'Spring Boot', 'Django', 'Flask', 'Express', 'FastAPI', 'Serverpod']);
const _database = SkillNeed('A database (PostgreSQL, MySQL or MongoDB)',
    ['PostgreSQL', 'MySQL', 'MongoDB', 'SQL Server', 'Oracle', 'SQLite', 'DynamoDB', 'Firebase', 'NoSQL']);
const _cloudProvider =
    SkillNeed('A cloud platform (AWS, Azure or GCP)', ['AWS', 'Azure', 'GCP']);

final roleProfiles = <RoleProfile>[
  RoleProfile('Software Developer', [
    _anyLanguage,
    _one('Data Structures'),
    _one('Algorithms'),
    _one('OOP'),
    _one('Git'),
  ], [
    _one('SQL'),
    _one('REST APIs'),
    _one('Docker'),
    _one('Unit Testing'),
    _one('Agile'),
    _one('System Design'),
  ]),
  RoleProfile('Frontend Developer', [
    _one('HTML'),
    _one('CSS'),
    _one('JavaScript'),
    _frontendFramework,
    _one('Git'),
  ], [
    _one('TypeScript'),
    _one('Redux'),
    const SkillNeed('Frontend testing (Jest or Cypress)', ['Jest', 'Cypress', 'Unit Testing']),
    _one('Accessibility'),
    _one('REST APIs'),
    _one('Figma'),
    const SkillNeed('A build tool (Webpack or Vite)', ['Webpack']),
  ]),
  RoleProfile('Backend Developer', [
    _backendLanguage,
    _one('SQL'),
    _one('REST APIs'),
    _database,
    _one('Git'),
  ], [
    _one('Docker'),
    _one('Redis'),
    _one('Microservices'),
    _cloudProvider,
    _one('CI/CD'),
    _one('Unit Testing'),
    _one('Kafka'),
    _one('System Design'),
  ]),
  RoleProfile('Full Stack Developer', [
    _one('HTML'),
    _one('CSS'),
    _one('JavaScript'),
    _frontendFramework,
    _backendLanguage,
    _database,
    _one('Git'),
    _one('REST APIs'),
  ], [
    _one('TypeScript'),
    _one('Docker'),
    _cloudProvider,
    _one('CI/CD'),
    _one('Unit Testing'),
    _one('GraphQL'),
  ]),
  RoleProfile('Data Analyst', [
    _one('SQL'),
    _one('Excel'),
    _one('Data Analysis'),
    const SkillNeed('A BI tool (Tableau or Power BI)', ['Tableau', 'Power BI']),
    _one('Statistics'),
    const SkillNeed('Python or R', ['Python', 'R']),
  ], [
    _one('Pandas'),
    _one('NumPy'),
    _one('Data Visualization'),
    _one('ETL'),
    _one('Jupyter'),
    _one('Machine Learning'),
  ]),
  RoleProfile('Cybersecurity Analyst', [
    _one('Cybersecurity'),
    _one('Computer Networks'),
    _one('Linux'),
    const SkillNeed('A SIEM tool (Splunk or similar)', ['SIEM', 'Splunk']),
    _one('Incident Response'),
    const SkillNeed('Vulnerability assessment or penetration testing',
        ['Vulnerability Assessment', 'Penetration Testing']),
    _one('OWASP'),
  ], [
    _one('Wireshark'),
    _one('Nmap'),
    _one('Cryptography'),
    _one('Python'),
    _one('Bash'),
    _one('IAM'),
    _one('Firewalls'),
  ]),
  RoleProfile('Cloud Engineer', [
    _cloudProvider,
    _one('Linux'),
    _one('Docker'),
    _one('Kubernetes'),
    const SkillNeed('Infrastructure as code (Terraform or Ansible)', ['Terraform', 'Ansible']),
    _one('CI/CD'),
    _one('Computer Networks'),
  ], [
    const SkillNeed('Scripting (Python or Bash)', ['Python', 'Bash']),
    _one('Helm'),
    _one('Prometheus'),
    _one('Grafana'),
    _one('Jenkins'),
    _one('Serverless'),
    _one('Git'),
  ]),
  RoleProfile('UI/UX Designer', [
    const SkillNeed('A design tool (Figma, Adobe XD or Sketch)', ['Figma', 'Adobe XD', 'Sketch']),
    _one('Wireframing'),
    _one('Prototyping'),
    _one('User Research'),
    const SkillNeed('UX or UI design', ['UX Design', 'UI Design']),
  ], [
    _one('Design Systems'),
    _one('Usability Testing'),
    _one('Accessibility'),
    _one('HTML'),
    _one('CSS'),
    _one('Photoshop'),
    _one('Illustrator'),
  ]),
  RoleProfile('Business Analyst', [
    _one('Business Analysis'),
    _one('Requirements Gathering'),
    _one('SQL'),
    _one('Excel'),
    _one('User Stories'),
    _one('Stakeholder Management'),
  ], [
    _one('UML'),
    _one('BPMN'),
    _one('Jira'),
    _one('Agile'),
    const SkillNeed('A BI tool (Tableau or Power BI)', ['Tableau', 'Power BI']),
    _one('Process Mapping'),
  ]),
];

/// The profile for [role], matching the listed names first and then common
/// wordings ("backend engineer", "sde", "ux designer"). Null for roles the
/// app has no skill profile for.
RoleProfile? profileForRole(String? role) {
  final r = (role ?? '').trim().toLowerCase();
  if (r.isEmpty) return null;
  for (final p in roleProfiles) {
    if (p.role.toLowerCase() == r) return p;
  }
  RoleProfile byName(String name) => roleProfiles.firstWhere((p) => p.role == name);
  bool has(String s) => r.contains(s);
  if (has('full stack') || has('full-stack') || has('fullstack')) return byName('Full Stack Developer');
  if (has('front')) return byName('Frontend Developer');
  if (has('back')) return byName('Backend Developer');
  if (has('data analyst') || has('analytics') || has('bi ')) return byName('Data Analyst');
  if (has('security') || has('soc ') || has('pentest')) return byName('Cybersecurity Analyst');
  if (has('cloud') || has('devops') || has('sre') || has('platform engineer')) return byName('Cloud Engineer');
  if (has('ux') || has('ui') || has('design')) return byName('UI/UX Designer');
  if (has('business analyst')) return byName('Business Analyst');
  if (has('software') || has('developer') || has('engineer') || has('sde') || has('programmer')) {
    return byName('Software Developer');
  }
  return null;
}

/// Which of the app's question-bank subjects a skill belongs to, so a resume
/// or job description can pick subjects for an interview.
const skillSubjects = <String, String>{
  'C': 'C Programming',
  'C++': 'C++',
  'Java': 'Java',
  'Spring Boot': 'Java',
  'Python': 'Python',
  'Django': 'Python',
  'Flask': 'Python',
  'FastAPI': 'Python',
  'Pandas': 'Python',
  'NumPy': 'Python',
  'JavaScript': 'JavaScript',
  'TypeScript': 'JavaScript',
  'Node.js': 'JavaScript',
  'Express': 'JavaScript',
  'React': 'Web Development',
  'Angular': 'Web Development',
  'Vue': 'Web Development',
  'Next.js': 'Web Development',
  'HTML': 'Web Development',
  'CSS': 'Web Development',
  'REST APIs': 'Web Development',
  'GraphQL': 'Web Development',
  'SQL': 'SQL',
  'MySQL': 'SQL',
  'PostgreSQL': 'SQL',
  'SQL Server': 'SQL',
  'Oracle': 'SQL',
  'MongoDB': 'DBMS',
  'NoSQL': 'DBMS',
  'DBMS': 'DBMS',
  'Redis': 'DBMS',
  'Data Structures': 'Data Structures and Algorithms',
  'Algorithms': 'Data Structures and Algorithms',
  'OOP': 'OOP',
  'Design Patterns': 'OOP',
  'Operating Systems': 'Operating Systems',
  'Linux': 'Operating Systems',
  'Multithreading': 'Operating Systems',
  'Computer Networks': 'Computer Networks',
  'Wireshark': 'Computer Networks',
  'Cybersecurity': 'Cybersecurity',
  'Network Security': 'Cybersecurity',
  'Penetration Testing': 'Cybersecurity',
  'OWASP': 'Cybersecurity',
  'Cryptography': 'Cybersecurity',
  'SIEM': 'Cybersecurity',
  'Splunk': 'Cybersecurity',
  'Incident Response': 'Cybersecurity',
  'Vulnerability Assessment': 'Cybersecurity',
  'AWS': 'Cloud Computing',
  'Azure': 'Cloud Computing',
  'GCP': 'Cloud Computing',
  'Docker': 'Cloud Computing',
  'Kubernetes': 'Cloud Computing',
  'Terraform': 'Cloud Computing',
  'Cloud Computing': 'Cloud Computing',
  'Serverless': 'Cloud Computing',
};

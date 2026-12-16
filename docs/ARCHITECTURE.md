# InterviewX — Architecture, Schema & Roadmap

AI-powered mock interview and career preparation platform.
Stack: Flutter Web (Material 3) · Serverpod (Dart) · PostgreSQL · configurable LLM provider.

## 1. System architecture

```
┌───────────────────────────┐        HTTPS / WebSocket        ┌──────────────────────────────────┐
│  interviewx_flutter (Web) │ ─────── generated client ─────▶ │  interviewx_server (Serverpod)   │
│  Material 3, Riverpod     │ ◀────── (interviewx_client) ─── │                                  │
│  Web Speech API (STT/TTS) │                                 │  Endpoints (thin, auth + validate)│
└───────────────────────────┘                                 │     │                            │
                                                              │  Services (business logic)       │
                                                              │   ├─ InterviewService            │
                                                              │   ├─ AiService ──▶ LlmProvider   │──▶ OpenAI-compatible API
                                                              │   ├─ EvaluationService           │     (key lives in server
                                                              │   ├─ ResumeService (PDF/DOCX)    │      passwords.yaml / env only)
                                                              │   ├─ AnalyticsService            │
                                                              │   ├─ CoachService                │
                                                              │   ├─ NotificationService         │
                                                              │   ├─ ReportService (PDF/CSV)     │
                                                              │   ├─ CodeExecutionService ───────│──▶ Sandbox provider (Judge0), optional
                                                              │   └─ AdminService                │
                                                              │     │                            │
                                                              │  Serverpod ORM + migrations      │
                                                              └─────────────┬────────────────────┘
                                                                            │
                                                                    PostgreSQL (+ Redis optional)
```

Key rules
- Serverpod is the only backend. All LLM calls originate on the server; the Flutter app never sees a key.
- Every endpoint checks the session (`session.authenticated`) and every query is scoped by the caller's user id.
  Admin endpoints extend a base endpoint that requires the `admin` scope, enforced server-side.
- Provider abstraction: `LlmProvider` interface with an OpenAI-compatible implementation (base URL, model and key
  come from config, so Azure/OpenRouter/local servers also work). If no key is configured the AI service reports
  `notConfigured` and the UI shows a setup message. Nothing is simulated silently; demo data is labelled `isDemo`.
- Code execution never runs on the Serverpod host. It goes to an external sandbox (Judge0-compatible URL in config).
  Without it the editor is labelled "practice only".
- Voice uses the browser Web Speech API (`SpeechRecognition`, `speechSynthesis`). Unsupported browsers fall back to text.
  Raw audio is never uploaded or stored.

## 2. Folder structure

```
interviewx/
├── docs/                      ARCHITECTURE.md, PROGRESS.md
├── interviewx_server/         Serverpod backend
│   ├── lib/src/models/        *.spy.yaml (schema + protocol classes)
│   ├── lib/src/endpoints/     thin endpoints
│   ├── lib/src/services/      business logic: ai/, resume/, reports/, coding/, admin/, ...
│   ├── lib/src/generated/     (generated)
│   ├── migrations/            (generated)
│   ├── config/                development.yaml, passwords.yaml (git-ignored)
│   └── test/
├── interviewx_client/         (generated client)
├── interviewx_flutter/        Flutter web app
│   ├── lib/core/              router, constants, formatting, errors
│   ├── lib/design_system/     buttons, cards, inputs, charts, states
│   ├── lib/features/          landing, auth, dashboard, interview, coding, resume,
│   │                          analytics, history, coach, bank, notifications,
│   │                          settings, admin
│   ├── lib/state/             Riverpod providers
│   └── test/
├── .env.example
└── README.md
```

## 3. Database schema (PostgreSQL via Serverpod ORM)

All tables carry `createdAt`. Ownership column is `authUserId`: a real foreign key to Serverpod's `serverpod_auth_core_user` with `ON DELETE CASCADE`, so deleting an account removes all of the user's data. Audit/AI-usage logs use `SET NULL` so history survives anonymised.

Implementation notes (as built in Phase 2):
- Our profile table is `AppUserProfile` because Serverpod's auth core already ships its own `UserProfile`.
- The notification model is `AppNotification` to avoid Flutter's built-in `Notification` class.
- Child tables reference the interview through `interviewId` (a field called `session` would shadow Serverpod's `session` parameter in generated code).
- `ResumeRecord.extractedText` and `CodingChallenge.hiddenTests` use `scope=serverOnly`, so they are never sent to clients.

| Table | Key fields | Relations / indexes |
|---|---|---|
| AppUserProfile (`app_user_profile`) | authUserId (unique), fullName, email, imageUrl, education, experienceLevel, targetRole, careerInterests, role (user/admin) | unique idx userId |
| UserSkill | userId, name, level | idx userId |
| UserSettings | userId (unique), themeMode, notifyPrefs, defaultDuration, language | unique idx userId |
| InterviewSession | userId, title, jobRole, experienceLevel, type, difficulty, durationMin, questionCount, answerMode, flags (followUps, hints, timer, readAloud), status, startedAt, completedAt, elapsedSeconds, finalScore, resumeId?, jobDescription?, isDemo | idx (userId, status), (userId, createdAt) |
| InterviewQuestion | sessionId, orderIndex, text, category, topic, parentQuestionId? (follow-up), isFollowUp, source (ai/bank), hint | FK session (cascade), idx sessionId |
| InterviewAnswer | questionId, sessionId, userId, text, mode (text/voice), skipped, timeSpentSec, submittedAt | FK question, unique questionId |
| AnswerEvaluation | answerId, relevance, accuracy, completeness, clarity, communication, problemSolving, overall, feedback, missingConcepts, mistakes, suggestions, improvedAnswer, studyTopics, star (JSON), source (ai/…), model, tokens | FK answer (cascade) |
| InterviewReport | sessionId (unique), userId, summary, strengths, weaknesses, recommendations, overallScore, source | FK session |
| ResumeRecord | userId, fileName, mimeType, sizeBytes, extractedText, createdAt | idx userId |
| ResumeAnalysis | resumeId, userId, skills, education, projects, experience, certifications, strengths, improvements, roleRelevance, questions, missingSkills, targetRole | FK resume |
| QuestionBank | category, subject, topic, difficulty, text, explanation, sampleAnswer, tags, isDemo | idx (category, difficulty) |
| BookmarkedQuestion | userId, questionBankId | unique (userId, questionBankId) |
| CodingChallenge | title, statement, difficulty, tags, starterCode (per language), testCases (JSON), isDemo | idx difficulty |
| CodingSubmission | userId, challengeId, language, code, status, passed, total, runtimeMs, mode (executed/practice) | idx (userId, challengeId) |
| LearningRecommendation | userId, kind (topic/question/plan), title, body, topic, source, createdAt, dismissed | idx userId |
| Notification | userId, kind, title, body, isRead, createdAt | idx (userId, isRead) |
| ActivityLog | userId?, action, entityType, entityId, metadata (no secrets), createdAt | idx userId, action |
| AiUsageLog | userId?, task, model, promptTokens, completionTokens, ok, createdAt | admin usage stats |

Consistency: interview completion (set status, score, report, notification, activity log) runs in one DB transaction.
Account deletion removes all of a user's rows in one transaction.

## 4. Roadmap

| Phase | Scope | Exit check |
|---|---|---|
| 1 | Architecture, toolchain, `serverpod create`, git, folder layout | project generated, server boots on local Postgres |
| 2 | Models, migrations, config, secrets handling | `serverpod generate` + migration applied |
| 3 | Auth (email) and profiles, route guards | register/login/logout works end to end |
| 4 | Design system, theme (dark/light/system), landing page, dashboard | `flutter analyze` clean, web build |
| 5 | Interview config and room, session persistence/recovery | create + answer + resume session |
| 6 | AI question generation and follow-ups (provider abstraction) | works with key; clear state without |
| 7 | Evaluation, STAR, reports, PDF/CSV | report downloads (done) |
| 8 | Voice (Web Speech) | graceful fallbacks | (done; browser speech only, no audio stored)
| 9 | Resume + JD analysis | DONE: PDF/DOCX text extraction with limits, rule-based analysis, opt-in AI review, tailored interviews, ownership enforced |
| 10 | Coding practice (+ sandbox provider) | DONE: Judge0-compatible client, 12 challenges, hidden tests server-only, labelled practice-only mode without a provider; real sandbox untested here |
| 11 | Analytics, notifications, coach, question bank, history | DONE: stats derived from DB; notifications created on poll (no scheduler); admin question UI in Phase 12 |
| 12 | Admin, security hardening, demo mode, tests, README, .env.example | DONE: admin panel enforced on the server, demo mode labelled `demo`, security headers and scan tests, README; deployment needs the user's Serverpod Cloud account |

Progress is tracked in `docs/PROGRESS.md`.

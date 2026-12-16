# InterviewX — Progress

Toolchain: Flutter 3.50.3 / Dart 3.14.3 (C:\src\flutter), serverpod_cli 4.2.0, Docker 29.5, PostgreSQL 16 (container).

## Phase 1 — Architecture, toolchain, project init — DONE
- [x] Architecture, schema, roadmap: docs/ARCHITECTURE.md
- [x] `serverpod create interviewx --database --auth --no-redis` (server, client, flutter)
- [x] Flutter web/windows platform files generated
- [x] Postgres container up (port 8090), initial migration applied, server answers on 8080/8082
- [x] git repo initialised; config/passwords.yaml is git-ignored

## Phase 2 — Models, migrations, config — DONE
- [x] 15 enums + 18 table models + `CodingTestCase` helper class (lib/src/models/)
- [x] `serverpod generate` OK; migration `20261216082531003-phase2-domain-models` applied to Docker Postgres
- [x] Verified in DB: 18 tables, cascade FKs to the auth user, unique/composite indexes
- [x] `dart analyze` clean for server + client
- [x] `.env.example`, `.env` git-ignored
- [x] Config fix: removed `database.dataPath` from development/test.yaml. With it, Serverpod 4 starts an *embedded* Postgres on 8090 instead of using Docker.

## Phase 3 — Authentication and user profiles — DONE
Backend
- [x] Password-based email auth (`EmailIdpBaseEndpoint`): registration with emailed code, login, forgot/reset password. Password policy (12+ chars, upper/lower/number/special) enforced by Serverpod's sign-in widget.
- [x] `ProfileEndpoint` (profile, skills, settings, picture, account info, account deletion), `AdminEndpoint` (role checked in the DB on every call), `AuthGuard`, `ProfileService`, validators, audit logger, structured `AppException` (codes: unauthenticated, forbidden, notFound, validation, conflict, ...).
- [x] User id always comes from the session; client DTOs never carry `role` or ids. Admin bootstrap through `INTERVIEWX_ADMIN_EMAIL`.
- [x] Account deletion removes everything via `ON DELETE CASCADE`.
- [x] 15 integration tests (auth, validation, isolation between users, admin enforcement, deletion). Found and fixed a real bug: duplicate settings row if settings were saved before the profile existed.
Frontend (Flutter web)
- [x] go_router with auth guard, Riverpod state, responsive shell (rail / bottom bar), login (Serverpod SignInWidget), dashboard placeholder with onboarding state, profile editor, security page (session info, sign out, sign out everywhere, delete account).
- [x] 7 unit tests; `flutter analyze` clean; `flutter build web` OK.
Verified end to end
- [x] `interviewx_client/tool/smoke_auth.dart` (14 checks against a running server) all pass.
- [x] In the browser: register with emailed code, land on dashboard, edit and save profile, reload (session and data persist), delete account via dialog, route guard redirects signed-out users.
Not covered yet
- Profile-picture upload happy path (validation paths are tested; actual image resize/storage not exercised).
- Forgot-password flow is provided by Serverpod and visible in the UI, but was not walked through.
- Preferences/Appearance settings pages arrive with the theme system in Phase 4 (the backend for settings exists).

## Phase 4 — Design system, theme, landing page, dashboard — DONE (see verification below)
Backend
- [x] `DashboardEndpoint.getDashboard` + `DashboardService`: every number is computed from the caller's own rows (total/completed interviews, average and best score of scored completed interviews, practice time, answered questions excluding skipped, score trend, 8 weekly and 6 monthly buckets, 5 latest interviews, active recommendations, recent activity). New accounts get zeros and empty lists.
- [x] 6 integration tests: unauthenticated rejected, brand-new account, computed statistics, no leakage between users, week/month bucketing, activity text.
Frontend
- [x] Design system in `lib/design_system`: tokens (spacing, radii, breakpoints), `buildTheme` (light and dark, Material 3, `AppPalette` extension for success/warning/info/gradients), `AppButton` (loading blocks double submits), `AppCard`, `AppTextField`, `AppDropdown`, `StatusChip`, `StatCard`, `SectionHeader`, `PageBody`, `LoadingState` / `EmptyState` / `ErrorState`, confirm and type-to-confirm dialogs, `BrandLogo`, `ThemeToggleButton`, `ProgressLineChart` (fl_chart, gaps instead of fake zeros).
- [x] Theme system: `ThemeModeNotifier` (light / dark / system), saved in SharedPreferences (works before sign-in and after reload) and in the account's `UserSettings.themeMode` after sign-in; the account value is adopted once per sign-in. Toggle in the landing nav, the app shell and Settings. The toggle icon shows the mode you switch TO.
- [x] Landing page: nav (Home, Features, How It Works, Login, Get Started), hero with the required headline and subheading, two CTAs, an illustration labelled "Illustrative preview", six features, four steps, benefits, final call to action, footer. Pages: About, Contact, Privacy Policy, Terms. Footer social links and the contact email appear only if configured with `--dart-define` (`CONTACT_EMAIL`, `GITHUB_URL`, `LINKEDIN_URL`, `X_URL`).
- [x] Dashboard: welcome, five stat cards, performance overview (score trend / weekly / monthly), recent interviews, recommended practice, recent activity, quick actions, onboarding card for incomplete profiles.
- [x] Settings page: appearance, default duration, interview language, four notification toggles and the AI-processing switch; each change saves immediately.
- [x] 27 Flutter tests (theme persistence and mapping, toggle really switches the whole UI, dashboard empty/real data/phone width, widgets, format helpers).
Decisions and limits
- Pricing section omitted: no plans exist. Testimonials omitted: the spec allows only clearly labelled samples in demo mode, which arrives later.
- Quick actions (Start Interview, Upload Resume, Practice Coding, View Analytics) are shown disabled with a "Soon" label until Phases 5, 9, 10 and 11, rather than as buttons that do nothing.
- The dashboard shows recommendations from the coach; notifications are in the bell and the Notifications page (Phase 11).
- Fixed along the way: a type-to-confirm dialog disposed its text controller while the closing animation was still running.

## Phase 5 — Interview configuration and interview room — DONE
Backend
- [x] `InterviewEndpoint` (`createInterview`, `getInterview`, `getActiveInterview`, `submitAnswer`, `skipQuestion`, `saveProgress`, `pauseInterview`, `resumeInterview`, `endInterview`) over `InterviewService`. The user id always comes from the session; every query is filtered by it, and someone else's interview looks exactly like a missing one (`notFound`).
- [x] `InterviewValidator`: role (max 80), duration in {10, 20, 30, 45}, 1 to 30 questions and at least 40 s per question, known subjects only, job description max 8000. Voice answers are rejected until Phase 8. Follow-ups and read-aloud are stored as off until they exist.
- [x] Built-in question bank (`question_bank_seed.dart`): 12 HR, 8 behavioural, 56 technical (14 subjects x 4, mixed difficulty), 10 coding-approach and 4 aptitude questions, each with a hint and a model answer. Loaded once on first start when the table is empty (`QuestionBankService.seedIfEmpty`); later edits and deletions are never overwritten. New column `question_bank.hint` (migration `phase5-question-hint`).
- [x] `QuestionSelector`: by type (HR, behavioural, technical with subject filter, coding incl. algorithm theory, mixed = people / technical / coding blend), closest difficulty first, avoids questions from the user's last 3 interviews, natural order (introduction, people, technical, coding). Tells the user when fewer questions matched than requested.
- [x] Lifecycle: submit and skip are idempotent (a re-sent answer keeps the first one), the last answer completes the interview in a transaction, pause/resume freezes time, ending early keeps answers and sets "Ended early", at most 5 unfinished interviews and 30 started per day. Elapsed time cannot run faster than the server clock, so practice hours cannot be inflated. Hints are stripped unless the user enabled them. Model answers never leave the server.
- [x] 33 integration tests (authentication, creation and selection, validation, answering, ownership across every operation, pause/resume/end, time clamping, dashboard figures).
Frontend
- [x] Start Interview page: every option from the spec, defaults from the profile and saved preferences, custom role, custom question count, subject chips (technical and mixed), job description, live validation with the reason shown and the button disabled, summary card, "resume unfinished interview" banner, plain statement that questions come from the question bank.
- [x] Interview room: progress bar, question N of M, timer (used / chosen, red when over), interviewer indicator ("Built-in question bank (no AI)"), category chip, hint on demand, text answer with local draft recovery, Submit, Skip, Pause (hides the question and stops the clock), End with confirmation, "Time's up" dialog (finish or keep going), 30 s save heartbeat, summary page for finished interviews. Reload restores everything from the server.
- [x] Dashboard: "Start New Interview" now works and recent interviews open their room or summary; navigation gains an Interview item.
- [x] 62 Flutter tests in total (form rules, clock, room behaviour with a fake server, Start page, plus earlier suites).
Verified in the browser (real server, real database, throwaway account, since deleted)
- Start page options and live summary; interview starts and opens the room; question text, hint on demand, timer; reload mid-answer restores the same question and the typed draft; submit moves on; skip is recorded as a skip; pause hides the question and freezes the clock; End asks for confirmation and shows an accurate summary; the dashboard counts and the recent-interviews list match the database rows; tapping a recent interview opens it.
- Found: elapsed time was only saved every 30 s, so a reload lost the unsaved seconds. Fixed in Phase 6 (server counts up to 90 s since the last save when it reports an in-progress interview).
- Not re-checked in the browser: the Phase 4 theme-sync fix (unit tested).
Not done on purpose (arrive later)
- Voice answers and read-aloud (Phase 8), follow-up questions and AI-generated questions (Phase 6), scores and reports (Phase 7), resume-based questions (Phase 9).
- Interviews are not scored yet: the dashboard shows "-" for scores and the summary page says nothing is scored.

## Phase 6 — AI question generation and follow-up system — DONE (with a stand-in provider, not a real model)
Backend (`services/ai/`)
- [x] Provider-agnostic `LlmClient` interface; `OpenAiCompatibleClient` speaks the chat-completions API used by OpenAI, Azure OpenAI, OpenRouter, Groq, Together, Ollama and vLLM. Configured only from server secrets/environment (`aiApiKey` password, `INTERVIEWX_AI_*`). The key is never sent to Flutter, never logged, and never appears in error messages. Remote providers must use https (http only for localhost).
- [x] Timeouts (30 s default, 15 s for follow-ups), at most one retry and only for temporary failures (network, rate limit, 5xx), none for auth/bad request/timeout. A request can ask for a single attempt.
- [x] `AiService.run`: one gateway for every model call: checks configuration, enforces a per-user hourly limit (default 60, counted from the database so it holds across restarts), and writes an `ai_usage_log` row (task, model, tokens, latency, outcome; never prompts or replies). A reply that parses but is unusable is logged as `unusableReply`.
- [x] Prompts treat the job description, answers and questions as quoted data between tags and tell the model never to follow instructions inside them. Output is JSON only, validated and cleaned before use (length bounds, duplicates, categories, markdown stripped, mixed interviews ordered people, technical, coding).
- [x] AI-written questions at interview creation (role, level, type, difficulty, subjects, job description, time per question, and a list of recent questions to avoid). Falls back to the question bank on any failure or when AI is not set up, and says so in the interview notice. A partial reply is topped up from the bank and every question carries its own source label (`ai` or `questionBank`).
- [x] Contextual follow-ups: after an answer the model decides whether one follow-up helps and writes it from what was actually said. At most one per question, never a follow-up to a follow-up, at most a third of the planned questions in total, none after the chosen time has run out, none after a skip. The follow-up is inserted right after its question. The model is called before the database transaction so the answer and its follow-up are saved together; if the model fails the answer is still saved and the user is told the follow-up could not be generated.
- [x] `AiEndpoint.getStatus` tells the app whether AI is available (host and model only).
- [x] Fix from Phase 5: a reload now counts up to 90 s of unsaved running time instead of losing it.
- [x] Tests: 34 unit tests (config, JSON extraction, parsers, the HTTP client against a real local stand-in server: headers, JSON mode, auth, 429/5xx retry, timeouts, malformed replies, key never leaked) and 31 integration tests (status, AI questions, partial top-up, failure and unusable-reply fallbacks, per-user rate limit, usage rows, prompt-injection handling, follow-up placement/limits/failure/idempotency/ownership, time-out rules, reload clock).
Frontend
- [x] Start page asks the server for AI status. States plainly whether AI is available (model and host shown) or not set up; "Let AI write the questions" and "Enable follow-up questions" are enabled only when the server says so, and the request never asks for AI the server denied.
- [x] Interview room labels each question "Written by AI" or "Built-in question bank (no AI)", marks follow-ups, shows server notices (for example a failed follow-up), and shows "The interviewer is thinking about your answer…" while waiting.
- [x] 69 Flutter tests.
Verified in the browser (real server and database, local stand-in provider, throwaway account)
- Start page showed "AI available (stand-in-model via 127.0.0.1)", AI and follow-up switches enabled. With no key configured it showed "AI is not set up on this server" and the switches disabled.
- AI interview: questions labelled "Written by AI"; the stand-in produced only 3 distinct questions, so the app topped up with 2 bank questions and said so ("The AI wrote 3 of 5 questions. 2 come from the built-in question bank and are labelled."). Each question kept its own source label.
- A short answer produced a follow-up that quoted the answer, placed right after its question, with a "Follow-up" chip; the counter grew from "of 5" to "of 6".
- With the provider switched off, an answer was still saved and the interview moved on with an on-screen notice naming the cause; no retry for follow-ups (one request seen by the provider).
- Database: questions, sources, follow-up order and skips as expected; `ai_usage_log` has one row per call, including the failure, and no column that can hold prompts or replies.
- Bug found and fixed: on Windows, Dart upper-cases environment variable names, so `SERVERPOD_PASSWORD_aiApiKey` arrived as `AIAPIKEY` and AI looked unconfigured. Secrets are now looked up case-insensitively (`services/common/secrets.dart`, unit tested).
Not verified with a real model
- No API key was available. The HTTP path, parsing, fallbacks and UI were exercised against a local stand-in server that imitates the OpenAI protocol with fixed templates (clearly labelled "Stand-in provider, not a real AI"). Question quality and follow-up relevance with a real model are therefore untested; set a key to try it.
Not done on purpose (arrive later)
- Scores and feedback (Phase 7), voice and read-aloud (Phase 8), resume-based questions (Phase 9).

## Phase 7 — Answer evaluation, reports, PDF/CSV export — DONE (with a stand-in provider, not a real model)
Backend (`services/reports/`, `services/ai/evaluation_prompts.dart`)
- [x] `ReportEndpoint`: `evaluateAnswer`, `generateReport`, `getReport`. The user id always comes from the session; every query is filtered by it; someone else's interview or answer looks like a missing one (`notFound`). Only finished interviews (completed or ended early) can be evaluated or reported.
- [x] Rubric: relevance, technical accuracy, completeness, clarity, communication, problem solving, each 0-100 with fixed bands (80+ strong, 60-79 solid, 40-59 partial, <40 weak) given to the model in the prompt. Technical accuracy and problem solving are optional (null for HR and behavioural questions). Each evaluation also stores the basis for the scores, feedback, positives, missing concepts, mistakes, suggestions, an improved answer and study topics.
- [x] The overall score of an answer is calculated by the server as a weighted average (relevance 20, accuracy 25, completeness 20, clarity 10, communication 10, problem solving 15; dimensions that do not apply are dropped and the rest re-weighted). A score the model volunteers is ignored. Scores are clamped to 0-100. Answers shorter than 3 words are capped at 15 per dimension and the basis says so.
- [x] STAR for HR and behavioural answers: situation, task, action, result each 0 (missing), 1 (partly), 2 (clear), plus a feedback sentence. Technical answers never carry STAR data.
- [x] Communication feedback is defined as observable features of the written answer only (wording, structure, detail, examples); the prompt and the report both say it is not a measure of confidence, personality, honesty or intelligence.
- [x] The answer is sent quoted inside `<answer>` tags with the "untrusted text" instruction; the question bank's model answer is passed as reference points. Temperature 0.2. Evaluating twice returns the stored evaluation with no second model call. An unusable model reply is an `aiFailure` and nothing is stored. Without a provider: `aiNotConfigured`, nothing stored, nothing invented.
- [x] Report: overall, technical, HR/behavioural and communication means, per-topic means, strengths, weaknesses, recommendations. All numbers are computed from stored evaluations. The summary text is written by the model from those numbers (never raw answers) and labelled `ai`; if that call fails or is unusable, or there is no provider, a summary calculated from the scores is used and labelled `computed` ("not written by an AI"). If only some answers could be scored, the summary says "Only X of Y answered questions could be scored". The report and the interview's final score are saved in one transaction; building it twice returns the same report.
- [x] The dashboard now counts a scored interview even if it was ended early (its score covers the questions answered); "completed" still means finished all questions.
- [x] Migration `phase7-evaluation` (technicalAccuracy and problemSolving become nullable). New enum value `ContentSource.computed`.
- [x] Tests: 25 unit (score formula, parser validation, caps, STAR, statistics, fallback summary) and 25 integration (rubric storage, idempotence, prompt contents, injection text, STAR, no-provider, bad reply, provider failure, skipped answers, unfinished interviews, ownership between users, report building and fallbacks, partial scoring, dashboard figures).
Frontend
- [x] Report page `/app/interview/:id/report`, reached from the summary's "View report" button. Scores the pending answers one request at a time with progress, keeps what was scored when one fails, offers "Try again" and "Build report from the N scored". Says plainly when no AI provider is set up. Shows the overall score ring, technical / HR / communication scores, summary with its source label, strengths, areas to improve, next steps, rubric averages, topic scores, "How scores are worked out", and every question with the answer, scores, basis, feedback, missing concepts, mistakes, suggestions, STAR breakdown, improved answer, study topics and the bank's reference answer.
- [x] Export: Download PDF, Export CSV and Print, built in the browser from the data the server returned to the owner. The PDF uses bundled Roboto (Latin, Greek, Cyrillic; other characters print as "?"), has header, candidate and interview details, scores with bars, summary with source note, per-question pages and page numbers. CSV cells that start with = + - @ are neutralised against spreadsheet formula injection and the file has a UTF-8 byte-order mark.
- [x] 92 Flutter tests (23 new: report states, scoring flow, STAR, source labels, CSV quoting and injection, PDF builds and refuses without a report).
Verified in the browser (real server and database, local stand-in provider, throwaway account)
- Summary page -> View report -> "3 answers will be sent..." -> Score my answers. While the stand-in was out of date and returned an unusable reply, the page showed "The AI reply could not be used" and "3 of 3 could not be scored", nothing was stored, and Try again worked once the stand-in was fixed.
- After scoring: overall 66.3 (Solid), technical 66, communication 67, summary labelled "Written by AI (stand-in-model)", rubric averages, per-question detail with scores and basis. Database rows match (3 evaluations, 1 report, session `finalScore` 66.3, usage log rows for every call including the failures). The dashboard then showed average and best score 66.
- Download PDF produced a valid PDF (`%PDF-1.5`, 3 pages, 36 KB) and Export CSV produced the expected file with a byte-order mark, header block and one row per question.
Not verified
- Not checked with a real model: the stand-in derives scores from answer length and labels itself "not a real AI", so scoring quality, prompt behaviour and JSON compliance of real models are untested.
- The PDF's layout was not inspected at readable size (the pane's PDF viewer only showed thumbnails); its text was checked with `pdftotext` and the structure with a sample generated in a test.
- The Print button was not clicked (it opens the browser's print dialog).
- STAR scoring and HR reports were verified by tests only, not in the browser.

## Phase 8 — Voice answers and read-aloud — DONE (checked with a scripted stand-in for the recogniser, not a real microphone)
How it works
- Speech is handled entirely by the user's browser (Web Speech API): `SpeechRecognition` / `webkitSpeechRecognition` for speech to text and `speechSynthesis` for reading questions. The server never sees audio; the app only sees the text the browser produces. There is no audio column anywhere in the database (a test checks this) and nothing records or uploads audio.
- Honest wording: the Start page and the privacy page say that in Chrome and Edge the browser may send audio to its own speech service to transcribe it. Browsers without recognition (for example Firefox) are told so and can type.
Frontend (`lib/core/voice/`, `lib/features/interview/voice_*.dart`, `lib/state/voice_state.dart`)
- [x] `SpeechRecognizerService` / `SpeechSynthesizerService` interfaces, a browser implementation (`speech_web.dart`, conditional import) and an "unsupported" stand-in that says so (used in tests and non-web builds). Tests use hand-driven fakes.
- [x] Start page: Voice and Both can be chosen only when the browser can recognise speech (otherwise greyed out with the reason); "Enable question reading" only when it can speak. A note explains the microphone prompt and the audio note above.
- [x] Interview room, voice or both: Start / Stop recording, microphone permission requested by the browser on first use, a "Recording" indicator with an animated waveform (it shows the microphone is open and whether speech was detected; it does not measure loudness), live text in the answer box (read-only while recording so typing cannot be overwritten), then the transcription stays editable before Submit. The language the browser listens for follows the saved interview language (English, Hindi, Spanish, French, German, Portuguese).
- [x] Answers are stored as `voice` if any dictation went into them, otherwise `text`, even in a voice interview. Typing always works.
- [x] Failures each have their own message and a way forward: permission denied (how to unblock), no speech / empty transcription, no microphone, speech service unreachable (network), unsupported language, unsupported browser. Text already heard before a failure is kept.
- [x] Read-aloud: the question is read automatically when it appears (if enabled and supported), with Listen/Replay, Pause audio, Resume audio and Stop audio. If the browser blocks automatic reading the room says so and Listen works. Starting the microphone stops the question audio so it is not recorded as the answer. Pausing, skipping, submitting or ending stops both.
- [x] Server: the validator now accepts voice/both and stores the read-aloud choice (it used to reject voice and force read-aloud off). A voice answer is still refused on a text-only interview.
- [x] Tests: 36 new or changed Flutter tests (controller transcript merging, failures, abort/reset, language mapping, reader, room flows for voice, typing fallback, unsupported browsers, auto-read, blocked auto-read, pause, next question, start page with and without support); 3 new server tests (modes stored, voice vs text input mode, no audio columns). 128 Flutter and 174 server tests pass; both analyzers are clean.
Verified in the browser (real server and database)
- Start page: Voice and Both selectable, microphone/privacy note shown, question reading switch on; interview created with `answerMode = voice`, `readAloudEnabled = true`.
- The first question was read aloud (the app called `speechSynthesis.speak` with the question text and `en-US`; the second question was read automatically after submitting the first). Whether sound actually came out was not checked.
- The pane's own recogniser really started and the pane blocked the microphone: the app showed "Microphone access was blocked..." and typing still worked.
- With a scripted stand-in for the browser's recogniser (it drives the real web code with the same event shapes, but it is not a microphone): recording indicator and waveform, interim then final text in the box, stop, editing the transcription, submit. The database row has `inputMode = voice`. Empty transcription and a network failure after partial speech showed the right messages and kept the partial text.
- With the recogniser removed: the room said "This browser can't turn speech into text..." and the Start page greyed out Voice and Both.
Not verified
- No real microphone, real transcription accuracy, real audio output or non-English recognition was tried: the pane blocks the microphone and I cannot speak into one. Please try it once in Chrome or Edge.
- Safari and Firefox behaviour is untested (Firefox has no recogniser; the fallback path is the one tested above).
- The waveform's look while speech is detected was seen, but its animation smoothness was not judged.

## Phase 9 — Resume analyzer and job-description analysis — DONE (AI review checked with a stand-in provider, not a real model)
How it works
- Upload (PDF or DOCX): the server checks the extension against the file's first bytes (`%PDF-`, ZIP header), size (at most 2 MB), a limit of 10 resumes per user and 10 uploads per hour, and a SHA-256 hash so the same file is not stored twice. The original file is NOT stored (`storagePath` is null). Only the extracted text (server-only field, never sent to the app) and the analysis are kept, and only for the owner. Other users' resume ids behave as "not found".
- Text extraction is pure Dart and runs with limits: DOCX is read as a zip with entry-count/size caps and path-traversal checks (macro-enabled files and non-Word zips are refused, zip bombs are capped); PDF is read with `dart_pdf_reader` plus an own text interpreter that follows the page transforms (encrypted PDFs are refused, at most 15 pages and 90,000 characters, inflate is capped). Scanned PDFs with no text layer are refused with a clear message; there is no OCR.
- Analysis by rules (labelled "Calculated by rules, not AI"): skills from a catalog of about 170, education, projects, work experience, certifications, strengths, improvements, role relevance for 9 roles, missing skills for the target role, and recommended questions. It is best-effort: unusual layouts can hide or merge entries, and the page says so.
- Analysis by AI is only run when the user clicks "Analyze with AI" and confirms a dialog that names the provider host and warns that contact details may be sent. The resume text is fenced as untrusted data in the prompt and capped at 12,000 characters. The result is labelled "Written by AI (<model>)". The Settings switch "allow AI processing" is now enforced by the server for every AI call (error code `aiDisabled`).
- Job description: paste text (at least 60 characters), optionally pick a role and a resume to compare with. By rules it finds required and preferred skills (it reads headings, and now also headings that appear inline in postings that lost their line breaks), responsibilities, years asked, a level guess, a role guess, matching practice subjects, and, with a resume, matched/missing skills and a match score. Nothing is sent to an AI.
- Tailored interviews: the Start page has "Use my resume" and "Paste the job description" (also reachable from the resume page's "Start an interview from this resume/job" buttons, which also carry the role and experience level). With AI, the model gets a summary of skills/projects/experience/education/certifications (no contact details, no raw text). Without AI, or if it fails, up to about 60% of the questions are built from fixed templates from the resume/job (labelled "Calculated", "Built from your resume or job description by the app (no AI)") and alternate with question-bank questions. The interview's source is `ai`, `computed` or `questionBank`, and notices say which.
Backend (`lib/src/services/resume/*`, `endpoints/resume_endpoint.dart`)
- [x] Endpoints: `uploadResume`, `listResumes`, `getResume`, `analyzeResume`, `deleteResume`, `analyzeJobDescription`. Activity log entries `resume_uploaded`, `resume_analyzed`, `resume_analyzed_ai` (no resume content in logs).
- [x] Migration `20261216114402418-resume-analysis`: `roleRelevanceScore` is nullable (a rule-based analysis has no score without a target role).
- [x] Tests: 11 extraction tests (real PDF, real DOCX, scanned PDF, garbage, encrypted, macro, zip bomb, path traversal), 28 analysis/parsing tests (including one-line postings), 30 endpoint tests (validation, dedupe, ownership, delete cascade, AI labelling/failure/disabled, JD, interviews from resume/JD). 243 server tests pass.
Frontend (`lib/features/resume/*`, `lib/state/resume_state.dart`)
- [x] Resume page with two tabs ("My resume", "Job description"), a Resume item in the sidebar, and a working "Upload Resume" quick action on the dashboard. Tests: 19 new Flutter tests (147 pass, analyzer clean).
Verified in the browser (real server, real database, files made for this test with fictional people)
- A real PDF (made by Edge) and a real DOCX (made by python-docx) were uploaded through the app's file input. Skills, 2 work entries, 2 projects, education and certifications were read correctly. The page shows "Calculated by rules, not AI".
- Re-analyzing for Backend Developer gave role relevance 93/100. "Analyze with AI" showed the consent dialog naming the provider host; after confirming, the result was labelled "Written by AI (stand-in-model)".
- A scanned-image PDF was refused with a clear message and nothing was stored. Resumes persisted across a page reload. Deleting asked for confirmation and removed the resume.
- Job description: analysed, compared with a resume, and handed to the Start page together with the resume. A tailored interview (AI off) started with questions quoting the resume's projects and skills, a banner said 3 questions are built by the app and not by an AI, and each question carried its label.
- Database: the original files are not stored (`storagePath` is null), the extracted text is there, interview 4 has `questionSource = computed` with alternating computed and question-bank questions, and the usage log has a `resumeAnalysis` row without any prompt or reply text.
- Found and fixed while checking: a job posting pasted on one line was filed entirely under "Nice to have" because the heading words appeared inside the line (fixed and covered by a test); the posting's experience-level guess was not passed to the Start page (now passed). After rebuilding, the same posting showed Java, Spring Boot, PostgreSQL, Docker, Kubernetes and AWS as required, Kafka, Terraform, Jenkins and CI/CD as nice to have, and the Start page opened with Backend Developer and 2-5 Years selected.
Not verified
- The AI review was produced by a stand-in provider ("not a real AI"), so the quality of a real model's review and its question-writing from a resume is untested.
- Only two fictional resumes were tried. Real resumes vary a lot (columns, tables, icons, other languages). Reading is best-effort and the page says so; non-Latin scripts are not specially handled.
- The Settings switch for AI processing was verified by tests only, not in the browser.
- The file-chooser was driven by a small script that hands the real input a real file (the pane cannot open an operating-system file dialog), so the dialog itself was not exercised.

## Phase 10 — Coding practice — DONE (checked against a stand-in execution service that never runs code; no real sandbox was available here)
How it works
- The Serverpod server NEVER runs submitted code. It forwards each test case to an external Judge0-compatible service (`POST {url}/submissions?base64_encoded=true&wait=true`) with a CPU limit and memory limit, and compares the output itself. Without a configured service the editor is a labelled practice-only editor: Run is refused (`codeExecutionUnavailable`), and "Save as practice (not run)" stores the attempt with status `practiceOnly`, which is never shown as passed or solved.
- Run checks the sample tests only and stores nothing. Submit checks the sample and hidden tests, stores the attempt (language, code, status, passed/total, time) and counts towards "solved". Hidden tests are server-only; the app only ever sees a verdict and a time for them. Output comparison ignores line endings, trailing spaces on each line and trailing blank lines, nothing else.
- The first test runs alone, so a compile error stops there; the rest run 3 at a time. Verdicts: passed, wrong answer, crashed, too slow, too much memory, did not compile. A provider failure (timeout, network, auth, 429/5xx, unreadable reply) is reported as `codeExecutionFailed` with no code, URL or token in the message, and nothing is stored.
- Limits: code at most 20,000 characters, no NUL; the language must be one the challenge has starter code for AND one the service is configured for; 30 runs plus submissions per user per 10 minutes (practice saves are not limited); only the last 20 attempts per challenge are shown. Code is stored only for its owner and is never logged.
- 12 built-in challenges (4 beginner, 6 intermediate, 2 advanced) with statement, tags, samples, 4-5 hidden tests and starter code in Python, JavaScript, Java, C++ and C. Expected outputs come from reference solutions in `tool/gen_coding_seed.py` (re-run it with `python -I tool/gen_coding_seed.py` to regenerate `coding_seed.dart`). Loaded once on first start when the table is empty.
- Configuration (all optional; see `.env.example`): `INTERVIEWX_CODE_EXEC_URL` (https, or http for localhost only), secret `codeExecApiKey`, `INTERVIEWX_CODE_EXEC_AUTH_HEADER`, `INTERVIEWX_CODE_EXEC_LANGUAGES` (Judge0 language ids; defaults are Judge0 CE 1.13: python 71, javascript 63, java 62, cpp 54, c 50), `..._CPU_SECONDS` (3), `..._MEMORY_MB` (128), `..._TIMEOUT_SECONDS` (20), `..._RATE_PER_10_MIN` (30). The Judge0 instance must keep network access off for submissions (its default) and should not be reachable from the internet. The earlier `.env.example` placeholder names (`INTERVIEWX_SANDBOX_URL`, `sandboxApiKey`) were never read by the code and are gone.
Backend (`lib/src/services/coding/*`, `endpoints/coding_endpoint.dart`)
- [x] `CodingEndpoint`: `getStatus`, `listChallenges`, `getChallenge`, `runCode`, `submitCode`, `getSubmissions`. Activity log: `code_run`, `code_submitted`, `code_saved_practice` (no code in logs).
- [x] No schema change (no migration): the coding tables came from Phase 2; Phase 10 only adds DTOs.
- [x] Tests: 31 unit tests (Judge0 reply mapping incl. line-wrapped base64, request shape and limits against a mock HTTP client, errors never leaking code/URL/token, output comparison, config parsing, seed data) and 25 endpoint tests with a fake executor (access, listing, practice-only mode, run vs submit, hidden tests reveal nothing, compile/runtime/time limit, provider failure stores nothing, per-user isolation, history order and limit, validation, rate limit, account deletion removes submissions). 299 server tests pass.
Frontend (`lib/features/coding/*`, `lib/state/coding_state.dart`)
- [x] Coding list (search, level chips, topic dropdown, "not solved yet", solved check, tests and attempts per card) and challenge page (statement, tags, samples, hidden-test note, language picker limited to what can really run, plain code editor with line numbers, Tab inserts 4 spaces, Esc then Tab leaves it, Reset to starter, per-language drafts, Run, Submit, per-test results, compiler output, attempt history with "Load code"). Two-column layout on wide screens, stacked on narrow ones. Sidebar item "Coding" and a working "Practice Coding" quick action on the dashboard (only "View Analytics" still says Soon).
- [x] The editor has NO syntax highlighting and says so on the page.
- [x] Flutter tests: 22 new (168 pass in total before the last two small fixes; the coding tests were re-run after them), analyzer clean.
Verified in the browser (real server, real database, a stand-in execution service)
- `tool/fake_judge0.dart` is a stand-in that speaks the Judge0 protocol but NEVER RUNS CODE. It answers from the stored expected outputs, steered by a marker comment in the submitted source (`FAKE_PASS <slug>`, `FAKE_PASS_SAMPLES <slug>`, `FAKE_WRONG`, `FAKE_COMPILE`, `FAKE_CRASH`, `FAKE_SLOW`). Start it with `dart run tool/fake_judge0.dart 2358` and set `INTERVIEWX_CODE_EXEC_URL=http://127.0.0.1:2358`.
- Practice-only mode (no URL): banner "Practice-only editor", only "Save as practice (not run)", result "Practice only (not run)" with no pass claim; the database row is `practiceOnly`, 0 of 7; the code text is not in the server log.
- With the stand-in: banner "Code runs in a sandbox" naming the host. The unmodified starter failed with expected versus actual output; samples-only passing gave 1 of 5 with hidden tests shown as verdict and time only; the all-pass marker gave Accepted 5 of 5 and the challenge got its solved check ("1 of 12 solved", "3 attempts"); compile error showed the compiler output; slow code showed "Too slow"; a crash showed the error output. Runs stored nothing (4 runs, 0 rows); the 3 submissions are in the history.
- The stand-in's log confirmed the server sent Python's language id 71, a 3 s CPU limit and 128 MB with each test.
- Dark and light themes both render correctly.
- Found and fixed while checking: clicking the empty part of the editor did not focus it (only clicking on a line of text did); the field now fills the editor box (test added). The page said "Submitting also runs N hidden tests" even in practice-only mode, where nothing runs; it now says the tests are only used when execution is set up (test added). These two fixes were confirmed in the browser (the click) and by tests only (the wording).
Not verified
- A REAL sandbox. No Judge0 instance was available (it needs privileged Docker, unreliable on Windows). The client is tested against a mock HTTP client and the stand-in, so the exact request and reply format against a real Judge0, its real language ids, and the real isolation (time, memory, filesystem, network) are untested. You must run Judge0 yourself, keep its network access off, and try it once.
- Languages other than Python were not run through the browser (Java, C++, C and JavaScript starter code exists and is validated by tests only; the starter programs themselves were never compiled or run here).
- The reference solutions that produce the expected outputs were run in the generator, but the starter code is not a solution, so no model solution was ever executed through the whole app.
- A phone-width layout was not looked at in the browser (the narrow stacked layout is covered by a widget test).

## Phase 11 — Analytics, history, question bank, notifications, coach — DONE (checked in the browser with the stand-in AI provider)

Built (no schema change, no migration: the tables came from Phase 2; Phase 11 adds DTOs, services and endpoints):
- **Analytics** (`AnalyticsEndpoint.getAnalytics(range)`): last 7/30/90 days or all time, computed from the caller's own rows. Overall interview score, average answer score, technical vs HR (technical/coding/aptitude vs hr/behavioral), communication average, completion rate, practice time, topic averages, weakest/strongest topics (never overlapping, and only with 2+ topics), score distribution, performance over time, daily (7/30 days) or weekly (90 days/all time) activity. A new account gets nulls, zeros and empty lists: nothing is invented. It also reports how many answer scores came from an AI and how many from the built-in rules.
- **History** (`HistoryEndpoint`): search (title, role, `#id`; LIKE characters are escaped), filter by type/status/difficulty, sort by date or score (unscored interviews always last), paging, delete (owner only, cascades, audit-logged). The page offers Resume for unfinished interviews, View report, and PDF/CSV export of the report.
- **Question bank** (`QuestionBankEndpoint`): search, filter by category/difficulty/subject, bookmarks, explanations (list results leave out the model answer; it is fetched per question), and "Practice this question" as an unscored self-check. Admin save/delete/list exist on the backend and re-check the admin role in the database on every call.
- **Notifications** (`NotificationEndpoint`): interview completed, report ready, daily reminder, weekly summary and recommended challenge, each honouring the user's notification switches; unread count, mark read, mark all read, delete, history (200 per user kept). **There is no background scheduler, no email and no push**: reminders and summaries are created when the app polls the unread count (every 60 s while open) or lists notifications, so they appear the next time the app is opened. Times are UTC.
- **Coach** (`CoachEndpoint`): rules over the caller's own scored answers produce topics to improve, study topics, rubric-dimension advice, a daily goal and a 5-day plan, all labelled "From your scores". An optional AI plan sends only topic names and averages (never answers, name or email), asks for confirmation naming the provider host, and stores rows labelled "AI plan". Dismissed rows stay dismissed.
- **Flutter**: Analytics, History, Coach, Question bank and Notifications pages; notification bell with unread badge; the navigation rail was replaced by a scrolling sidebar (twelve destinations would not fit a rail) and a phone bottom bar with a "More" sheet; the dashboard's "View Analytics" action is enabled.

Verification:
- Server: 350 tests pass (51 new: analytics, history, bank, notifications, coach). Tests found and fixed a real bug (scores sorted with unscored interviews first).
- Flutter: 191 tests pass (22 new); `flutter analyze` and `dart analyze` are clean. A test found a real bug (history rows without keys let a deleted row's busy spinner move to the next row; fixed).
- Browser pass (throwaway account, stand-in AI): Analytics showed the real figures and period buttons; History listed the 3 interviews with Resume/View report/export and `#2` search found one; the Coach said honestly that only one topic is scored; the question bank listed 90 questions, loaded a model answer on demand and bookmarked; Notifications showed the real weekly summary and a recommendation, and "Mark all as read" cleared the badge. Delete-with-confirmation, the AI plan and the phone layout were covered by tests only. One wording fix (a double space in the coach summary) was made after the last server rebuild, so the running server still has it.
- Not verified here: the question-bank admin screens (backend only; the admin UI is Phase 12), real AI plans (no provider key; tests use a fake model), notification timing over real days, and PDF export from the History page in the browser.


## Phase 12 — Admin panel, security, demo mode, tests, README — DONE (checked in the browser with the stand-in AI provider)

Built (no schema change, no migration):
- **Admin backend** (`AdminEndpoint`, `AdminService`): `getOverview` (users, new and active users, interviews, completed, in progress, reports, scored answers, coding submissions, AI requests/failures/tokens/latency by task over 30 days, audit-log events by action over 7 days, database check with latency, AI provider status, code-execution status, question bank counts), `listUsers` (search, paging), `setUserRole` (cannot change your own role; audit-logged), `listReports` (owner, title, score, source only) and `deleteReport` (audit-logged; the interview stays and the owner can rebuild the report). Every method starts with `AuthGuard.requireAdmin`, which reads the role from the database. Admin bootstrap: `INTERVIEWX_ADMIN_EMAIL` (already existed). Question bank admin methods already existed (Phase 11).
- **Privacy rule:** an admin sees counts, scores, names and emails, never another user's answers, resume text or report text.
- **Demo mode** (`DemoEndpoint`, `DemoService`): `loadDemoData` inserts one `[Demo sample]` interview (3 answers, 3 evaluations, 1 report, all `ContentSource.demo`), `removeDemoData` deletes only that interview and its rows, `isLoaded`. Loading twice is refused. Analytics counts demo answers separately (`demoAnswers`) and says so in its footnote. **While loaded, demo scores are included in the analytics and dashboard averages**; the page says how many answers are demo and removing the demo data restores the user's own figures.
- **Security:** `SecurityHeadersMiddleware` (nosniff, DENY framing, no referrer, microphone-only Permissions-Policy, COOP same-origin) on the web server; a source-scan test requires `requireLogin => true` on every endpoint class and `requireAdmin` in every admin method; a log-scan test rejects `session.log` calls that mention answers, keys, passwords or resume text. No CSP or HSTS in the app: they belong on the reverse proxy and need the real origin (documented in the README).
- **Flutter:** Admin panel (Overview, Users, Question bank with add/edit/delete editor, Reports) at `/app/admin`, listed in the sidebar and phone "More" sheet only for admins; "Demo data" card in Settings; analytics footnote for demo answers. The panel makes no admin call until the profile (and role) has loaded.
- **Docs:** `README.md` (all sections the spec asks for), `.env.example`, `AGENTS.md` (app notes added, first-version paragraph removed, MCP and checklist info kept), this file and `ARCHITECTURE.md`.

Verification:
- Server: 381 tests pass (30 new in `admin_demo_test.dart`, `endpoint_security_test.dart`, `security_headers_test.dart`); `dart analyze` clean. Includes: every admin method refuses a normal user and an anonymous caller, a demotion takes effect on the next call, overview figures match seeded rows, role rules, report listing never includes report text, demo load/remove/isolation.
- Flutter: 206 tests pass (15 new in `admin_test.dart`); `flutter analyze` clean. Tests found two real bugs, both fixed: the user search called `setState` with a Future (crash), and the panel called the admin API before the role had loaded.
- Browser pass (throwaway account made admin in the local database, stand-in AI): the Overview figures matched direct SQL counts (1 user, 3 interviews, 2 in progress, 1 report, 3 scored answers, 4 coding submissions, 16 AI requests, 90 questions); the Users tab showed "You" with no role button on the own row; the Question bank tab listed 90 questions, the editor validated an empty form, saved a test question (stored, audit event `question_created`) and deleted it after a confirmation (`question_deleted`); the Reports tab showed owner/title/score/source with no report text. Demo data: loaded from Settings, listed in History with the `[Demo sample]` prefix, its report carried a "Demo data" chip and text, Analytics said "3 are demo sample data", the card survived a reload, and Remove deleted only the demo interview (the 3 real interviews and their scores remained).
- Not verified here: changing another user's role and deleting a report in the browser (only one account existed; tests cover both), the Admin entry on a phone-width screen (tests only), the Admin page for a non-admin in the browser (tests only), real AI and a real Judge0 (see the README), and deployment to Serverpod Cloud (needs the user's account).
- The AI/“AI scored” labels seen in the browser come from the local stand-in provider, which is not a real AI.

## Windows notes (learned the hard way)
- Run only ONE Dart process that needs native assets at a time, or use the bundle. Dart stages native DLLs in `%TEMP%\dart_native_assets_<hash>`; a second Dart process exiting deletes that shared folder and a running server then fails with "native Argon2 library could not be loaded" (HTTP 500 on sign-up) and `relic_native` warnings.
- Robust option: `dart build cli --target bin/main.dart --output build/server`, then run `build\server\bundle\bin\main.exe` from `interviewx_server`.
- Windows Firewall asks once per executable path; **Cancel** is fine because everything uses localhost.
- `database.dataPath` in config makes Serverpod start an embedded Postgres; it is removed so Docker is used.
- Dev verification codes are printed in the server log (`Registration code for <email>: <code>`), not emailed.

## Pending
- [x] Phase 4  Design system, landing page, dashboard
- [x] Phase 5  Interview config + room
- [x] Phase 6  AI question generation + follow-ups
- [x] Phase 7  Evaluation + reports
- [x] Phase 8  Voice
- [x] Phase 9  Resume + JD analysis
- [x] Phase 10 Coding practice
- [x] Phase 11 Analytics, notifications, coach, question bank, history (admin question UI deferred to Phase 12)
- [x] Phase 12 Admin, security, demo mode, tests, README, .env.example
- [ ] Still needs the user: Serverpod Cloud sign-up and deploy, a real AI key, optionally a real Judge0, a real-microphone check in Chrome/Edge, submission

## Run locally
```
cd interviewx_server
docker compose up --detach postgres
dart bin/main.dart --apply-migrations
# new terminal
cd interviewx_flutter
flutter run -d chrome
```

# InterviewX

AI-powered mock interview and career preparation platform, built with **Flutter Web**, **Serverpod 4** (Dart) and **PostgreSQL**.

Users register, set up a profile, practise HR / technical / coding interviews by text or voice, get rubric-based feedback and reports, and track their progress. A separate admin panel manages users, the question bank and reports.

> **Honest status.** Everything described here is implemented and was checked, but the AI and code-execution services were only exercised against local *stand-ins* (a fake LLM and a fake Judge0 that never runs code), because no real API key or sandbox was available while building. See [What is and is not verified](#what-is-and-is-not-verified). Without an AI key the app still works: it falls back to the built-in question bank and says so on screen. It never pretends that an AI scored anything.

---

## Contents

1. [Features](#features)
2. [Technology stack](#technology-stack)
3. [Architecture](#architecture)
4. [Folder structure](#folder-structure)
5. [Prerequisites](#prerequisites)
6. [Installation and first run](#installation-and-first-run)
7. [PostgreSQL setup](#postgresql-setup)
8. [Serverpod setup, code generation and migrations](#serverpod-setup-code-generation-and-migrations)
9. [Environment variables](#environment-variables)
10. [AI provider setup](#ai-provider-setup)
11. [Code execution setup (optional)](#code-execution-setup-optional)
12. [Admin accounts](#admin-accounts)
13. [Running the server and the Flutter app](#running-the-server-and-the-flutter-app)
14. [Testing](#testing)
15. [Security model](#security-model)
16. [What is and is not verified](#what-is-and-is-not-verified)
17. [Deploying to Serverpod Cloud](#deploying-to-serverpod-cloud)
18. [Screenshots](#screenshots)
19. [Troubleshooting](#troubleshooting)

---

## Features

| Area | What it does |
|---|---|
| **Accounts** | Email and password registration with an emailed code, login, logout, forgot password, session management, profile (name, picture, education, experience, target role, skills, interests), account deletion that removes all of a user's data. |
| **Landing page** | Public page with hero, features, how it works and benefits. No fabricated testimonials or pricing. |
| **Dashboard** | Welcome message, stat cards, performance charts, recent interviews, recommended practice, quick actions, recent activity. Every number comes from the database; a new account sees an onboarding state. |
| **Interviews** | Configure role, level, type, subjects, difficulty, duration, question count, answer mode and options. Interview room with timer, progress, hints, skip, pause/resume, end with confirmation, draft saving and recovery after a reload. |
| **AI questions and follow-ups** | The server asks a configurable OpenAI-compatible model for questions and for a follow-up that quotes your last answer. Without AI it uses the 90-question built-in bank and labels every question's source. |
| **Evaluation and reports** | Six-criterion rubric (relevance, technical accuracy, completeness, clarity, communication, problem solving) plus STAR for HR/behavioural answers. The overall score is a fixed weighted average computed by the server, not a number the model chooses. PDF, CSV and print export. |
| **Voice** | Browser speech recognition for answers (editable before submitting) and speech synthesis to read questions aloud. Clear messages for blocked microphone, unsupported browser, empty transcript and network failure, always with a typing fallback. Audio is never uploaded or stored by InterviewX. |
| **Resume and job description** | PDF/DOCX upload with type, size and safety checks, text extraction, skills/education/projects/experience/certifications, role relevance, missing skills, tailored interview questions. Optional AI review. Paste a job description to generate a tailored interview. |
| **Coding practice** | 12 challenges, editor, language picker, samples, hidden tests, Run and Submit, history. Code runs only in an external Judge0-compatible sandbox; without one the editor is labelled practice-only. |
| **Analytics and history** | 7/30/90-day and all-time ranges, five charts, strongest and weakest topics; searchable, filterable, sortable history with resume, report, export and delete. |
| **AI coach** | Advice built only from your own scored answers; an optional AI study plan that sends only topic names and averages. |
| **Question bank** | Search, filter by category, difficulty and technology, bookmarks, model answers, practise a single question. |
| **Notifications** | Interview completed, report ready, daily reminder, weekly summary, recommendations; unread count, mark read, delete. Created when the app polls (there is no background scheduler, email or push). |
| **Settings** | Profile, theme (dark / light / system), notification choices, default duration, language, AI-processing consent, security and session information, **demo data**. |
| **Demo mode** | One click in Settings adds a clearly labelled sample interview with scores and a report; one click removes it. See [Demo mode](#demo-mode). |
| **Admin panel** | Platform figures, AI usage, activity, system health and integration status, user management, question bank management, report management. All enforced on the server. |
| **Themes and layout** | Dark-first Material 3 design with a working light theme and system preference, persisted. Responsive from phone to desktop. |

### Demo mode

Settings → **Demo data** → *Load demo data* inserts one interview titled `[Demo sample] Backend Developer interview` with three scored answers and a report. Every row is marked `demo`: the analytics page counts it separately ("3 are demo sample data"), reports show a "Demo sample" chip, and the text says it is not your own practice and not AI output. While it is loaded its scores **are counted in your averages** (the analytics footnote says how many answers are demo); remove it to see only your own figures. *Remove demo data* deletes only that interview. Your real interviews are never touched, and one user's demo data is invisible to everyone else. Demo data works without an AI key.

---

## Technology stack

- **Frontend:** Flutter Web, Dart, Material 3, Riverpod, go_router, fl_chart.
- **Backend:** Serverpod 4.2 (Dart), Serverpod ORM and migrations, Serverpod authentication (email identity provider).
- **Database:** PostgreSQL 16 (Docker for development).
- **AI:** any OpenAI-compatible chat-completions API (OpenAI, OpenRouter, Azure-style gateways, Ollama or vLLM on localhost), called only from the server.
- **Code execution:** a Judge0-compatible service (optional).
- **Voice:** browser Web Speech API (recognition and synthesis).
- **Reports:** PDF and CSV generated in the app from server data.

---

## Architecture

```
┌───────────────────────────┐        HTTP / WebSocket        ┌───────────────────────────────────┐
│  interviewx_flutter (Web) │ ─────── generated client ────▶ │  interviewx_server (Serverpod)    │
│  Material 3, Riverpod     │ ◀────── (interviewx_client) ── │                                   │
│  Web Speech API (STT/TTS) │                                │  Endpoints: auth check, validation│
└───────────────────────────┘                                │        │                          │
                                                             │  Services: business logic         │
                                                             │   ├─ Interview / Question bank    │
                                                             │   ├─ AiService ──▶ LLM provider   │──▶ OpenAI-compatible API
                                                             │   ├─ Evaluation / Report          │    (key is read on the
                                                             │   ├─ Resume (PDF/DOCX, JD)        │     server only)
                                                             │   ├─ Analytics / Coach            │
                                                             │   ├─ Notifications / Demo         │
                                                             │   ├─ Coding ─────────────────────▶│──▶ Judge0-compatible sandbox
                                                             │   └─ Admin                        │    (optional, separate host)
                                                             │        │                          │
                                                             │  Serverpod ORM + migrations       │
                                                             └────────────────┬──────────────────┘
                                                                              │
                                                                         PostgreSQL
```

Rules the code follows:

- Serverpod is the only backend. No AI key ever reaches Flutter.
- Every endpoint demands a signed-in user, and every query is scoped to the caller's user id (a source-level test fails the build if an endpoint forgets `requireLogin`).
- Admin methods re-read the caller's role from the database on every call.
- Submitted code never runs on the Serverpod host.
- Whenever a result could come from more than one place, it carries a source label: `ai`, `questionBank`, `computed` (built-in rules) or `demo`.

More detail: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md). Build log and verification notes: [docs/PROGRESS.md](docs/PROGRESS.md).

---

## Folder structure

```
interviewx/
├── README.md
├── AGENTS.md                      notes for AI coding agents working on this repo
├── .env.example                   every setting, no secrets
├── docs/                          ARCHITECTURE.md, PROGRESS.md
├── interviewx_server/             Serverpod backend
│   ├── bin/main.dart              entry point
│   ├── config/                    development / staging / production / test .yaml
│   │                              passwords.yaml (git-ignored, holds secrets)
│   ├── docker-compose.yaml        development and test PostgreSQL
│   ├── lib/server.dart            server setup (auth, web server, security headers)
│   ├── lib/src/models/            *.spy.yaml: tables, enums and DTOs
│   ├── lib/src/endpoints/         thin endpoints (auth + validation)
│   ├── lib/src/services/          ai/ analytics/ admin/ auth/ bank/ coach/ coding/ common/
│   │                              demo/ history/ interview/ notifications/ reports/
│   │                              resume/ user/
│   ├── lib/src/generated/         GENERATED, do not edit
│   ├── migrations/                GENERATED SQL migrations
│   ├── test/                      unit/ and integration/ tests
│   ├── tool/                      fake_judge0.dart (local stand-in for the sandbox)
│   └── web/app/                   the built Flutter web app, served by the server
├── interviewx_client/             GENERATED client package, do not edit
└── interviewx_flutter/            Flutter web app
    ├── lib/core/                  router, constants, formatting, errors
    ├── lib/design_system/         theme, tokens, buttons, cards, inputs, charts, states
    ├── lib/features/              landing, auth, dashboard, interview, resume, coding,
    │                              analytics, history, coach, bank, notifications,
    │                              settings, admin, shell
    ├── lib/state/                 Riverpod providers and repositories
    └── test/                      widget and unit tests
```

The shared package is `interviewx_client`: Serverpod generates it from the server's models and endpoints, and the Flutter app depends on it.

---

## Prerequisites

| Tool | Version used | Notes |
|---|---|---|
| Flutter | 3.50.3 (Dart 3.14.3) | https://docs.flutter.dev/get-started/install |
| Serverpod CLI | 4.2.0 | `dart pub global activate serverpod_cli` |
| Docker Desktop | any recent | runs PostgreSQL in development |
| git | any | |

Add `%LOCALAPPDATA%\Pub\Cache\bin` (Windows) or `~/.pub-cache/bin` to your `PATH` so the `serverpod` command is found. Open a new terminal after changing `PATH`.

---

## Installation and first run

The commands below are PowerShell on Windows, which is what this project was built and checked on. On macOS or Linux, use the same commands with `/` paths.

```powershell
# 1. Get the code and install dependencies
cd interviewx
dart pub get                      # the folder is a Dart workspace; this resolves all three packages

# 2. Start PostgreSQL (see the next section)
cd interviewx_server
docker compose up -d postgres

# 3. Build the Flutter web app and put it where the server serves it
cd ..\interviewx_flutter
flutter build web --release
Remove-Item ..\interviewx_server\web\app\* -Recurse -Force -ErrorAction SilentlyContinue
Copy-Item build\web\* ..\interviewx_server\web\app -Recurse -Force

# 4. Run the server (creates or updates the tables on first start)
cd ..\interviewx_server
dart bin/main.dart --apply-migrations
```

Open **http://localhost:8082** for the app. The API is on port 8080.

On Windows, `dart bin/main.dart` can fail when Dart's temporary native-library folder is removed while the server runs (symptom: registration returns a 500 error). Run from a self-contained build instead:

```powershell
cd interviewx_server
dart build cli --target bin/main.dart --output build/server
build\server\bundle\bin\main.exe --apply-migrations
```

### Create the first account

In development the email provider is in console mode: **the sign-up verification code is printed in the server's console**, not emailed. Register in the app, then copy the code from the server output.

---

## PostgreSQL setup

`interviewx_server/docker-compose.yaml` defines two databases: development on **port 8090** (`interviewx`) and test on **port 9090** (`interviewx_test`).

```powershell
cd interviewx_server
docker compose up -d postgres          # development database
docker compose ps                      # check it is running
docker compose down                    # stop (data is kept in a Docker volume)
docker compose down -v                 # stop AND delete all development data
```

`config/development.yaml` points the server at `localhost:8090`. The database password lives in `config/passwords.yaml` (git-ignored, so it is **not in this repository**) and must match the one in `docker-compose.yaml`.

**On a fresh clone, create `interviewx_server/config/passwords.yaml` first.** The compose file ships with the placeholders `change-me-dev-password` and `change-me-test-password`; either keep them for local development or change both files together. Generate your own long random values for the other secrets:

```yaml
development:
  database: 'change-me-dev-password'      # must equal POSTGRES_PASSWORD for the dev database
  serviceSecret: '<random string>'
  emailSecretHashPepper: '<random string>'
  jwtHmacSha512PrivateKey: '<random string, 32+ characters>'
  jwtRefreshTokenHashPepper: '<random string>'
test:
  database: 'change-me-test-password'
  emailSecretHashPepper: '<random string>'
  jwtHmacSha512PrivateKey: '<random string, 32+ characters>'
  jwtRefreshTokenHashPepper: '<random string>'
# Add `staging:` and `production:` blocks with the same keys (plus serviceSecret) before deploying.
```

> Never commit `passwords.yaml` and never reuse development values for staging or production. If you already ran the database with other passwords, keep using those in both places or recreate it with `docker compose down -v`.

Server tests do not need Docker: `config/test.yaml` makes Serverpod start its own temporary PostgreSQL.

---

## Serverpod setup, code generation and migrations

Models are `*.spy.yaml` files in `interviewx_server/lib/src/models`. After changing a model or an endpoint:

```powershell
cd interviewx_server
serverpod generate                              # regenerates lib/src/generated and ../interviewx_client
serverpod create-migration --tag <short-name>   # only after changing a model that has a `table:`
dart bin/main.dart --apply-migrations           # applies pending migrations at startup
```

Never hand-edit `lib/src/generated/` or the `interviewx_client` package. Migration folders are generated; commit them.

Endpoint paging and filter parameters must be nullable (for example `int? offset`) because generated test helpers make parameters with defaults `required`.

---

## Environment variables

Copy the keys you need from [.env.example](.env.example). Serverpod reads secrets from `config/passwords.yaml` **or** from environment variables named `SERVERPOD_PASSWORD_<name>`. Other settings are plain environment variables.

| Variable | Purpose | Default |
|---|---|---|
| `SERVERPOD_PASSWORD_database` | PostgreSQL password | from `passwords.yaml` |
| `SERVERPOD_PASSWORD_jwtHmacSha512PrivateKey`, `..._jwtRefreshTokenHashPepper`, `..._emailSecretHashPepper` | Authentication secrets | from `passwords.yaml` |
| `SERVERPOD_PASSWORD_aiApiKey` | AI provider key (server only). Empty means AI is off. | empty |
| `INTERVIEWX_AI_BASE_URL` | OpenAI-compatible base URL | `https://api.openai.com/v1` |
| `INTERVIEWX_AI_MODEL` | Model name | `gpt-4o-mini` |
| `INTERVIEWX_AI_TIMEOUT_SECONDS` | Request timeout | `30` |
| `INTERVIEWX_AI_RATE_LIMIT_PER_HOUR` | AI requests per user per hour | `60` |
| `INTERVIEWX_AI_JSON_MODE` | `false` if the provider rejects `response_format: json_object` | `true` |
| `INTERVIEWX_CODE_EXEC_URL` | Judge0-compatible sandbox URL. Empty means practice-only coding. | empty |
| `SERVERPOD_PASSWORD_codeExecApiKey`, `INTERVIEWX_CODE_EXEC_AUTH_HEADER` | Sandbox authentication | `X-Auth-Token` |
| `INTERVIEWX_CODE_EXEC_LANGUAGES` | Language ids of your Judge0 build | Judge0 CE 1.13 ids |
| `INTERVIEWX_CODE_EXEC_CPU_SECONDS`, `..._MEMORY_MB`, `..._TIMEOUT_SECONDS`, `..._RATE_PER_10_MIN` | Sandbox limits and rate limit | `3`, `128`, `20`, `30` |
| `INTERVIEWX_ADMIN_EMAIL` | Account promoted to administrator | empty |

Windows note: Dart upper-cases environment variable names there, so `SERVERPOD_PASSWORD_aiApiKey` arrives as `AIAPIKEY`. InterviewX matches secret names without regard to case, so both forms work.

PowerShell example:

```powershell
$env:SERVERPOD_PASSWORD_aiApiKey = "sk-..."          # your real key, never committed
$env:INTERVIEWX_AI_MODEL = "gpt-4o-mini"
```

---

## AI provider setup

1. Create an API key with an OpenAI-compatible provider.
2. Set `SERVERPOD_PASSWORD_aiApiKey` (or add `aiApiKey` to `config/passwords.yaml`), and set `INTERVIEWX_AI_BASE_URL` and `INTERVIEWX_AI_MODEL` if you are not using OpenAI.
3. Restart the server. The Start Interview page then offers AI questions and follow-ups, and reports can be AI-scored.

Examples: OpenRouter `https://openrouter.ai/api/v1`; Ollama `http://localhost:11434/v1` (set `INTERVIEWX_AI_JSON_MODE=false` if the model rejects JSON mode). Remote providers must use `https`; plain `http` is accepted only for localhost.

What the server does with it:

- The key is read only on the server and is never sent to Flutter.
- Prompts and model replies are **not** logged or stored. `AiUsageLog` records the task, model, token counts, latency and success only.
- Requests have a timeout and a per-user hourly rate limit. Retries are limited to failures worth retrying.
- Replies must be valid JSON in the expected shape; otherwise the user is told the reply could not be used and nothing is stored.
- Each user can switch AI processing off in Settings; the server then sends nothing to the provider for that user.
- Resume text is sent to the provider only if the user asks for an AI review of that resume.

---

## Code execution setup (optional)

The Serverpod server never runs submitted code. To enable Run and Submit, run a [Judge0](https://github.com/judge0/judge0) instance on a separate host, keep network access **off** for submissions (its default), do not expose it to the internet, and set `INTERVIEWX_CODE_EXEC_URL` (https required except for localhost). The app sends per-test CPU and memory limits and only offers languages your instance supports. Without a URL the coding page says it is practice-only and refuses to run anything.

`interviewx_server/tool/fake_judge0.dart` is a local stand-in used for development checks. **It never runs code**; do not use it as a sandbox.

---

## Admin accounts

Roles are stored in `app_user_profile.role` (`user` or `admin`) and checked on the server on every admin call.

- **Make the first admin:** set `INTERVIEWX_ADMIN_EMAIL` to that account's email and restart. The account is promoted when its profile is next loaded (the action is written to the audit log as `admin_bootstrap`).
- **Make more admins:** an admin opens **Admin → Users** and uses *Make admin* / *Remove admin*. You cannot change your own role, so the platform can never be left without an administrator.
- **Direct database fallback** (for example when `INTERVIEWX_ADMIN_EMAIL` was not set):

  ```powershell
  docker exec interviewx_server-postgres-1 psql -U postgres -d interviewx -c "UPDATE app_user_profile SET role='admin' WHERE email='you@example.com';"
  ```

The Admin item appears in the sidebar only for admins, but hiding it is cosmetic: every admin endpoint refuses non-admins and anonymous callers.

What an admin can see: counts, scores, account names and emails, AI token usage, audit-event counts and system health. An admin **cannot** read another user's answers, resume text or report text; the report list shows owner, title, score and source only.

---

## Running the server and the Flutter app

**Production-style (one process serves everything):** build the web app, copy it to `interviewx_server/web/app`, start the server (see [Installation](#installation-and-first-run)). App: http://localhost:8082, API: http://localhost:8080.

**Hot-reload development** (optional): run `flutter run -d chrome` in `interviewx_flutter` while the server runs. The app finds the API through `/assets/assets/config.json` served by the server, or defaults to `localhost:8080`.

**Windows firewall:** the first run may show a Windows Defender Firewall prompt for `dartvm.exe` or `main.exe`. Everything here uses `localhost`, so *Cancel* is fine. Allow **Private networks only** if you want other devices on your network to reach the dev server.

---

## Testing

```powershell
# Server: unit and integration tests (starts its own temporary PostgreSQL)
cd interviewx_server
dart analyze
dart test

# Flutter
cd ..\interviewx_flutter
flutter analyze
flutter test
```

At the last full run: **381 server tests** and **206 Flutter tests** passed with both analyzers clean. Coverage by area:

| Area | Tests |
|---|---|
| Authentication, profile, account deletion | sign-in required everywhere, validation, deletion removes all of a user's rows |
| Authorization | a source scan that every endpoint class requires login, every admin method checks the admin role, question-bank management is admin-only; admin methods refuse normal users and anonymous callers; role changes take effect on the next call |
| Data ownership | per-user isolation for interviews, answers, resumes, reports, coding submissions, notifications, bookmarks, demo data |
| Interviews and AI | creation and validation, question generation and follow-ups against a fake model, answer submission, failures and outages, rate limits, AI switched off |
| Evaluation and reports | rubric maths, STAR, parsing of bad model output, report building, PDF/CSV content |
| Resume and job description | real PDF and DOCX extraction, scanned/encrypted/zip-bomb/macro files, parsing |
| Coding | Judge0 request and reply mapping, hidden tests never exposed, limits, practice-only mode |
| Analytics, history, coach, bank, notifications | figures from seeded rows, sorting, filters, paging |
| Admin and demo | overview figures, user search and role rules, report listing/deletion, demo load/remove/isolation |
| Security | response headers, no secrets or answers in log calls |
| Flutter | form validation, navigation and route guards, theme switching, interview and voice workflows with fake speech, error states, responsive layouts, admin panel and Admin nav visibility, demo card |

Integration checks run against a live server with `interviewx_client/tool/smoke_auth.dart`.

---

## Security model

- **Authentication:** Serverpod email identity provider; passwords are hashed with a server-side pepper; JWT access and refresh tokens; protected routes in the app and `requireLogin` on every endpoint.
- **Authorization:** every query filters by the caller's user id; ownership is re-checked on the server for every id the client sends; admin role read from the database on every admin call.
- **Input validation:** lengths, enums, counts and ids are validated on the server; the ORM uses parameterised queries; `LIKE` wildcards in search text are escaped.
- **Uploads:** PDF and DOCX only, 2 MB limit, type and structure checks, zip-bomb and macro rejection; only extracted text and its analysis are stored, never the file. Profile pictures are validated by type and size.
- **Rate limiting:** AI requests, code runs and uploads are limited per user, counted from the audit log.
- **Secrets:** read only on the server from `passwords.yaml` or environment variables; `.env` files and `passwords.yaml` are git-ignored; keys are never logged or sent to the client.
- **Privacy:** no passwords, tokens, keys, answers or resume text in logs; no prompts or model replies stored; no audio stored; hidden coding tests and resume text are `serverOnly` model fields.
- **Audit log:** sign-ups, interviews, reports, uploads, code runs, role changes, report deletions, demo data and account deletion are recorded without sensitive content.
- **Web headers:** `X-Content-Type-Options: nosniff`, `X-Frame-Options: DENY`, `Referrer-Policy: no-referrer`, `Permissions-Policy` (microphone for this site only), `Cross-Origin-Opener-Policy: same-origin`.
- **Not in the app, add at your reverse proxy in production:** HTTPS and HSTS, and a `Content-Security-Policy` written for your real origin (Flutter web needs WebAssembly and font sources allowed).
- **Fairness:** feedback comes from observable properties of the written or transcribed answer only. InterviewX does not claim to measure confidence, personality, honesty or intelligence from voice or appearance.

---

## What is and is not verified

Checked (automated tests plus manual passes in a browser):

- Registration, login, profile editing, account deletion, protected routes.
- Interview creation, room, recovery after reload, follow-ups, scoring, reports, PDF and CSV download, analytics, history, coach, question bank, notifications, resume upload, coding practice, voice flow with a scripted recogniser, admin panel, demo data.

**Not verified, and you should check before relying on them:**

- **Real AI quality.** No API key was available. Question wording, follow-up relevance, scoring and study plans were exercised with a local stand-in that labels itself "not a real AI".
- **A real Judge0 sandbox.** Only a fake that never runs code was used. Its real request/reply format, language ids and isolation are untested. Only Python went through the browser; starter programs for other languages were never compiled or run.
- **Real microphone and audio.** The pane used for checking blocks the microphone and cannot play sound. Try voice once in Chrome or Edge. Safari and Firefox are untested and may lack speech recognition.
- **Profile picture upload (happy path) and the forgot-password email flow.** Validation paths are tested; the full flows were not walked through.
- **PDF layout.** The PDF's text and structure are tested; its visual layout was not inspected at reading size. The browser print dialog was not opened.
- **Phone-width layouts** are covered by widget tests only.
- **Notification timing over real days.** There is no scheduler; reminders and weekly summaries appear when the app polls.
- **Deployment.** Serverpod Cloud deployment was not performed (it needs your account).

---

## Deploying to Serverpod Cloud

**Live deployment:** https://interviewx.serverpod.space/ (API: https://interviewx.api.serverpod.space/). It runs on a Starter-plan Serverpod Cloud project with a managed PostgreSQL database. The server scales to zero after about five minutes without traffic, so the first request after a quiet spell can take a few seconds.

How it was deployed (from `interviewx_server`, signed in with `scloud auth login`):

1. `scloud project create interviewx --plan starter --enable-db`, then `scloud project link interviewx` (writes `scloud.yaml` and `.scloudignore`).
2. Cloud manages the database password, JWT keys, peppers and the email-code service. Check with `scloud password list`.
3. `scloud variable set SERVERPOD_MAX_REQUEST_SIZE 8388608` so resume and picture uploads (up to 2 MB, base64-encoded) fit.
4. Build the web app against the live API and copy it into the server folder (the folder is git-ignored, and `.scloudignore` includes it in the upload):

   ```powershell
   cd interviewx_flutter
   flutter build web --release --base-href / --dart-define=SERVER_URL=https://interviewx.api.serverpod.space/
   Copy-Item -Recurse -Force build\web ..\interviewx_server\web\app
   ```

5. `scloud deploy` (use `--wet-run --show-files` first to preview). Migrations are applied automatically on every deploy.

Optional settings, none of which are configured on the live site yet:

- **Admin:** register an account, then `scloud variable set INTERVIEWX_ADMIN_EMAIL you@example.com` and `scloud deploy --restart`.
- **AI:** `scloud password set aiApiKey <key>` and `scloud variable set INTERVIEWX_AI_MODEL <model>` (plus `INTERVIEWX_AI_BASE_URL` for a non-OpenAI provider), then `scloud deploy --restart`. Without a key the app says AI is not set up and uses the question bank.
- **Code execution:** set the `INTERVIEWX_CODE_EXEC_*` variables to a sandbox such as Judge0. Without it the coding editor is practice-only.

The free trial covers the first month of the first Starter project. Add billing details in the console before it ends or the project is suspended.

---

## Screenshots

No screenshots are checked in. To add them, run the app, take captures, save them under `docs/screenshots/`, and reference them here:

```markdown
![Dashboard](docs/screenshots/dashboard.png)
![Interview room](docs/screenshots/interview-room.png)
![Report](docs/screenshots/report.png)
![Admin panel](docs/screenshots/admin.png)
```

---

## Troubleshooting

| Symptom | Likely cause and fix |
|---|---|
| `serverpod` is not recognised | Add the pub cache `bin` folder to `PATH` and open a new terminal. |
| Server cannot connect to the database | `docker compose up -d postgres` in `interviewx_server`; check port 8090 is free and the password in `config/passwords.yaml` matches `docker-compose.yaml`. |
| `--apply-migrations` fails | The database drifted from the migrations. In development, `docker compose down -v` then start again to recreate it (this deletes data). |
| Registration returns a 500 error on Windows | Run the server from the `dart build cli` bundle (see Installation). |
| No verification code arrives | Development mode prints codes to the **server console**; nothing is emailed. |
| Start page says AI is not set up | `SERVERPOD_PASSWORD_aiApiKey` is empty or the server was not restarted after setting it. Question-bank practice still works. |
| "The AI reply could not be used" | The model returned something that is not the expected JSON. Try again, or set `INTERVIEWX_AI_JSON_MODE=false` for models that reject JSON mode. |
| Coding page says practice-only | `INTERVIEWX_CODE_EXEC_URL` is empty. Set it to your Judge0 URL. |
| Voice buttons are disabled | The browser has no speech recognition. Use Chrome or Edge, allow the microphone, or type your answer. |
| Microphone blocked | Click the lock icon in the address bar and allow the microphone for this site. |
| The browser keeps showing an old version of the app | The web build is cached. Hard-reload, or open the app with a new query string such as `?v=2`. |
| Admin item missing | Your account is not an admin. See [Admin accounts](#admin-accounts), then reload. |
| Generated code is out of date or does not compile | Run `serverpod generate` in `interviewx_server`. |
| Port 8080, 8081 or 8082 already in use | Stop the other process or change the ports in `config/development.yaml`. |
| Windows Firewall prompt | Cancel is fine for localhost use. |

---

## License and credits

Built for a Serverpod bootcamp project. Sample questions and challenges are original text written for this project.

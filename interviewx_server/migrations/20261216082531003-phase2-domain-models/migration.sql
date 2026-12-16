BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "activity_log" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid,
    "action" text NOT NULL,
    "entityType" text,
    "entityId" bigint,
    "details" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "activity_log_owner_idx" ON "activity_log" USING btree ("authUserId", "createdAt");
CREATE INDEX "activity_log_action_idx" ON "activity_log" USING btree ("action");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ai_usage_log" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid,
    "task" text NOT NULL,
    "model" text NOT NULL,
    "promptTokens" bigint NOT NULL DEFAULT 0,
    "completionTokens" bigint NOT NULL DEFAULT 0,
    "latencyMs" bigint NOT NULL DEFAULT 0,
    "success" boolean NOT NULL,
    "errorCode" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "ai_usage_log_created_idx" ON "ai_usage_log" USING btree ("createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "answer_evaluation" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "interviewId" bigint NOT NULL,
    "answerId" bigint NOT NULL,
    "relevance" bigint NOT NULL,
    "technicalAccuracy" bigint NOT NULL,
    "completeness" bigint NOT NULL,
    "clarity" bigint NOT NULL,
    "communication" bigint NOT NULL,
    "problemSolving" bigint NOT NULL,
    "overallScore" double precision NOT NULL,
    "scoreRationale" text NOT NULL,
    "feedback" text NOT NULL,
    "positives" json NOT NULL,
    "missingConcepts" json NOT NULL,
    "mistakes" json NOT NULL,
    "suggestions" json NOT NULL,
    "improvedAnswer" text NOT NULL,
    "studyTopics" json NOT NULL,
    "starSituation" bigint,
    "starTask" bigint,
    "starAction" bigint,
    "starResult" bigint,
    "starFeedback" text,
    "source" text NOT NULL,
    "model" text,
    "promptTokens" bigint,
    "completionTokens" bigint,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "answer_evaluation_answer_idx" ON "answer_evaluation" USING btree ("answerId");
CREATE INDEX "answer_evaluation_session_idx" ON "answer_evaluation" USING btree ("interviewId");
CREATE INDEX "answer_evaluation_owner_idx" ON "answer_evaluation" USING btree ("authUserId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_notification" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "kind" text NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "link" text,
    "isRead" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "app_notification_owner_read_idx" ON "app_notification" USING btree ("authUserId", "isRead");
CREATE INDEX "app_notification_owner_created_idx" ON "app_notification" USING btree ("authUserId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_user_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "fullName" text NOT NULL,
    "email" text NOT NULL,
    "imageUrl" text,
    "education" text,
    "experienceLevel" text,
    "targetRole" text,
    "careerInterests" json NOT NULL,
    "role" text NOT NULL DEFAULT 'user'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "app_user_profile_auth_user_idx" ON "app_user_profile" USING btree ("authUserId");
CREATE INDEX "app_user_profile_email_idx" ON "app_user_profile" USING btree ("email");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "bookmarked_question" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "questionId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "bookmarked_question_owner_question_idx" ON "bookmarked_question" USING btree ("authUserId", "questionId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "coding_challenge" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "title" text NOT NULL,
    "statement" text NOT NULL,
    "difficulty" text NOT NULL,
    "tags" json NOT NULL,
    "starterCode" json NOT NULL,
    "sampleTests" json NOT NULL,
    "hiddenTests" json,
    "isDemo" boolean NOT NULL DEFAULT false,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "coding_challenge_slug_idx" ON "coding_challenge" USING btree ("slug");
CREATE INDEX "coding_challenge_difficulty_idx" ON "coding_challenge" USING btree ("difficulty");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "coding_submission" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "challengeId" bigint NOT NULL,
    "language" text NOT NULL,
    "code" text NOT NULL,
    "status" text NOT NULL,
    "executionMode" text NOT NULL,
    "passedCount" bigint NOT NULL DEFAULT 0,
    "totalCount" bigint NOT NULL DEFAULT 0,
    "runtimeMs" bigint,
    "output" text,
    "errorMessage" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "coding_submission_owner_challenge_idx" ON "coding_submission" USING btree ("authUserId", "challengeId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "interview_answer" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "interviewId" bigint NOT NULL,
    "questionId" bigint NOT NULL,
    "text" text NOT NULL,
    "inputMode" text NOT NULL DEFAULT 'text'::text,
    "skipped" boolean NOT NULL DEFAULT false,
    "timeSpentSeconds" bigint NOT NULL DEFAULT 0,
    "submittedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "interview_answer_question_idx" ON "interview_answer" USING btree ("questionId");
CREATE INDEX "interview_answer_session_idx" ON "interview_answer" USING btree ("interviewId");
CREATE INDEX "interview_answer_owner_idx" ON "interview_answer" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "interview_question" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "interviewId" bigint NOT NULL,
    "orderIndex" bigint NOT NULL,
    "text" text NOT NULL,
    "category" text NOT NULL,
    "topic" text,
    "hint" text,
    "isFollowUp" boolean NOT NULL DEFAULT false,
    "parentQuestionId" bigint,
    "bankQuestionId" bigint,
    "source" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "interview_question_session_idx" ON "interview_question" USING btree ("interviewId", "orderIndex");
CREATE INDEX "interview_question_owner_idx" ON "interview_question" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "interview_report" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "interviewId" bigint NOT NULL,
    "overallScore" double precision NOT NULL,
    "technicalScore" double precision,
    "hrScore" double precision,
    "communicationScore" double precision,
    "topicScores" json NOT NULL,
    "summary" text NOT NULL,
    "strengths" json NOT NULL,
    "weaknesses" json NOT NULL,
    "recommendations" json NOT NULL,
    "source" text NOT NULL,
    "model" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "interview_report_session_idx" ON "interview_report" USING btree ("interviewId");
CREATE INDEX "interview_report_owner_idx" ON "interview_report" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "interview_session" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "resumeId" bigint,
    "title" text NOT NULL,
    "jobRole" text NOT NULL,
    "experienceLevel" text NOT NULL,
    "interviewType" text NOT NULL,
    "difficulty" text NOT NULL,
    "durationMinutes" bigint NOT NULL,
    "plannedQuestionCount" bigint NOT NULL,
    "answerMode" text NOT NULL,
    "subjects" json NOT NULL,
    "jobDescription" text,
    "followUpsEnabled" boolean NOT NULL DEFAULT true,
    "hintsEnabled" boolean NOT NULL DEFAULT false,
    "timerEnabled" boolean NOT NULL DEFAULT true,
    "readAloudEnabled" boolean NOT NULL DEFAULT false,
    "status" text NOT NULL DEFAULT 'inProgress'::text,
    "questionSource" text NOT NULL,
    "elapsedSeconds" bigint NOT NULL DEFAULT 0,
    "finalScore" double precision,
    "isDemo" boolean NOT NULL DEFAULT false,
    "startedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "interview_session_owner_status_idx" ON "interview_session" USING btree ("authUserId", "status");
CREATE INDEX "interview_session_owner_created_idx" ON "interview_session" USING btree ("authUserId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "learning_recommendation" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "kind" text NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "topic" text,
    "priority" bigint NOT NULL DEFAULT 0,
    "source" text NOT NULL,
    "dismissed" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "learning_recommendation_owner_idx" ON "learning_recommendation" USING btree ("authUserId", "dismissed");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "question_bank" (
    "id" bigserial PRIMARY KEY,
    "category" text NOT NULL,
    "subject" text NOT NULL,
    "topic" text,
    "difficulty" text NOT NULL,
    "text" text NOT NULL,
    "explanation" text,
    "sampleAnswer" text,
    "tags" json NOT NULL,
    "isDemo" boolean NOT NULL DEFAULT false,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "question_bank_category_difficulty_idx" ON "question_bank" USING btree ("category", "difficulty");
CREATE INDEX "question_bank_subject_idx" ON "question_bank" USING btree ("subject");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "resume_analysis" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "resumeId" bigint NOT NULL,
    "targetRole" text,
    "summary" text NOT NULL,
    "skills" json NOT NULL,
    "education" json NOT NULL,
    "projects" json NOT NULL,
    "experience" json NOT NULL,
    "certifications" json NOT NULL,
    "strengths" json NOT NULL,
    "improvements" json NOT NULL,
    "missingSkills" json NOT NULL,
    "recommendedQuestions" json NOT NULL,
    "roleRelevanceScore" bigint NOT NULL,
    "source" text NOT NULL,
    "model" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "resume_analysis_owner_idx" ON "resume_analysis" USING btree ("authUserId");
CREATE INDEX "resume_analysis_resume_idx" ON "resume_analysis" USING btree ("resumeId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "resume_record" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "fileName" text NOT NULL,
    "mimeType" text NOT NULL,
    "sizeBytes" bigint NOT NULL,
    "contentHash" text NOT NULL,
    "storagePath" text,
    "extractedText" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "resume_record_owner_idx" ON "resume_record" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_settings" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "themeMode" text NOT NULL DEFAULT 'system'::text,
    "notifyInterviewComplete" boolean NOT NULL DEFAULT true,
    "notifyDailyReminder" boolean NOT NULL DEFAULT true,
    "notifyWeeklySummary" boolean NOT NULL DEFAULT true,
    "notifyRecommendations" boolean NOT NULL DEFAULT true,
    "defaultDurationMinutes" bigint NOT NULL DEFAULT 20,
    "preferredLanguage" text NOT NULL DEFAULT 'en'::text,
    "allowAiProcessing" boolean NOT NULL DEFAULT true,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_settings_owner_idx" ON "user_settings" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_skill" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "name" text NOT NULL,
    "level" text NOT NULL DEFAULT 'beginner'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_skill_owner_name_idx" ON "user_skill" USING btree ("authUserId", "name");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "activity_log"
    ADD CONSTRAINT "activity_log_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ai_usage_log"
    ADD CONSTRAINT "ai_usage_log_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "answer_evaluation"
    ADD CONSTRAINT "answer_evaluation_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "answer_evaluation"
    ADD CONSTRAINT "answer_evaluation_fk_1"
    FOREIGN KEY("interviewId")
    REFERENCES "interview_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "answer_evaluation"
    ADD CONSTRAINT "answer_evaluation_fk_2"
    FOREIGN KEY("answerId")
    REFERENCES "interview_answer"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "app_notification"
    ADD CONSTRAINT "app_notification_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "app_user_profile"
    ADD CONSTRAINT "app_user_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "bookmarked_question"
    ADD CONSTRAINT "bookmarked_question_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "bookmarked_question"
    ADD CONSTRAINT "bookmarked_question_fk_1"
    FOREIGN KEY("questionId")
    REFERENCES "question_bank"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "coding_submission"
    ADD CONSTRAINT "coding_submission_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "coding_submission"
    ADD CONSTRAINT "coding_submission_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "coding_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "interview_answer"
    ADD CONSTRAINT "interview_answer_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "interview_answer"
    ADD CONSTRAINT "interview_answer_fk_1"
    FOREIGN KEY("interviewId")
    REFERENCES "interview_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "interview_answer"
    ADD CONSTRAINT "interview_answer_fk_2"
    FOREIGN KEY("questionId")
    REFERENCES "interview_question"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "interview_question"
    ADD CONSTRAINT "interview_question_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "interview_question"
    ADD CONSTRAINT "interview_question_fk_1"
    FOREIGN KEY("interviewId")
    REFERENCES "interview_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "interview_report"
    ADD CONSTRAINT "interview_report_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "interview_report"
    ADD CONSTRAINT "interview_report_fk_1"
    FOREIGN KEY("interviewId")
    REFERENCES "interview_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "interview_session"
    ADD CONSTRAINT "interview_session_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "interview_session"
    ADD CONSTRAINT "interview_session_fk_1"
    FOREIGN KEY("resumeId")
    REFERENCES "resume_record"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "learning_recommendation"
    ADD CONSTRAINT "learning_recommendation_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "resume_analysis"
    ADD CONSTRAINT "resume_analysis_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "resume_analysis"
    ADD CONSTRAINT "resume_analysis_fk_1"
    FOREIGN KEY("resumeId")
    REFERENCES "resume_record"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "resume_record"
    ADD CONSTRAINT "resume_record_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_settings"
    ADD CONSTRAINT "user_settings_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_skill"
    ADD CONSTRAINT "user_skill_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR interviewx
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('interviewx', '20261216082531003-phase2-domain-models', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216082531003-phase2-domain-models', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;

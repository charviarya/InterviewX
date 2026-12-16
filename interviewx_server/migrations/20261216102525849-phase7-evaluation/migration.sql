BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "answer_evaluation" ALTER COLUMN "technicalAccuracy" DROP NOT NULL;
ALTER TABLE "answer_evaluation" ALTER COLUMN "problemSolving" DROP NOT NULL;

--
-- MIGRATION VERSION FOR interviewx
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('interviewx', '20261216102525849-phase7-evaluation', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216102525849-phase7-evaluation', "timestamp" = now();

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

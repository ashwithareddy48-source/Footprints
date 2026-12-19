BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "discoveries" (
    "id" bigserial PRIMARY KEY,
    "userId" text NOT NULL,
    "placeId" bigint NOT NULL,
    "unlockedAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "stories" (
    "id" bigserial PRIMARY KEY,
    "placeId" bigint NOT NULL,
    "title" text NOT NULL,
    "content" text NOT NULL,
    "imageUrl" text,
    "audioUrl" text,
    "source" text NOT NULL,
    "isApproved" boolean NOT NULL
);


--
-- MIGRATION VERSION FOR footprints
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('footprints', '20261219142634845', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219142634845', "timestamp" = now();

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

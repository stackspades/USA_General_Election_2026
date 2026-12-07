CREATE TABLE IF NOT EXISTS public."RaceDetail"
(
    "RaceDetail_ID" bigserial NOT NULL,
    "RaceDetail_UUID" uuid NOT NULL DEFAULT uuidv4(),
    "RaceID" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "StatePostal" character(5) COLLATE pg_catalog."default" NOT NULL,
    "ReportingUnitName" character varying(100) COLLATE pg_catalog."default" NOT NULL,
    "ReportingUnitID" character varying(20) COLLATE pg_catalog."default" NOT NULL,
    "PollClosingTime" timestamp with time zone NOT NULL,
    "LastUpdated" timestamp with time zone NOT NULL,
    "Candidate1ID" character varying(10) COLLATE pg_catalog."default" NOT NULL,
    "Candidate1VoteCount" integer,
    "Candidate1VotePct" double precision,
    "Candidate2ID" character varying(10) COLLATE pg_catalog."default",
    "Candidate2VoteCount" integer,
    "Candidate2VotePct" double precision,
    "Candidate3ID" character varying(10) COLLATE pg_catalog."default",
    "Candidate3VoteCount" integer,
    "Candidate3VotePct" double precision,
    "ApDataHASH" character varying(200) COLLATE pg_catalog."default" NOT NULL,
    "DateUploaded" timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT "RaceDetail_pkey" PRIMARY KEY ("RaceDetail_ID")
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public."RaceDetail"
    OWNER to postgres;

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "RaceDetail_ID"
    SET (pg_attver=4227644720);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "RaceDetail_UUID"
    SET (pg_attver=4227644720);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "RaceID"
    SET (pg_attver=4227644720);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "StatePostal"
    SET (pg_attver=4227644720);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "ReportingUnitName"
    SET (pg_attver=4227644720);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "ReportingUnitID"
    SET (pg_attver=4227644720);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "PollClosingTime"
    SET (pg_attver=4227644720);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "LastUpdated"
    SET (pg_attver=25606973984);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "Candidate1ID"
    SET (pg_attver=25606973984);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "Candidate1VoteCount"
    SET (pg_attver=25606973984);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "Candidate1VotePct"
    SET (pg_attver=25606973984);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "Candidate2ID"
    SET (pg_attver=25606973984);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "Candidate2VoteCount"
    SET (pg_attver=25606973984);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "Candidate2VotePct"
    SET (pg_attver=25606973984);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "Candidate3ID"
    SET (pg_attver=25606973984);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "Candidate3VoteCount"
    SET (pg_attver=25606973984);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "Candidate3VotePct"
    SET (pg_attver=25606973984);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "ApDataHASH"
    SET (pg_attver=25606973984);

ALTER TABLE IF EXISTS public."RaceDetail"
    ALTER COLUMN "DateUploaded"
    SET (pg_attver=25606973984);
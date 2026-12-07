CREATE TABLE IF NOT EXISTS public."RaceProgress"
(
    "ID" bigserial NOT NULL,
    "UUID" uuid NOT NULL DEFAULT uuidv4(),
    "RaceID" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "StatePostal" character varying(5) COLLATE pg_catalog."default" NOT NULL,
    "StateName" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "RegisteredVoters" integer,
    "RaceCallDateTime" timestamp without time zone,
    "ReportingUnitID" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "ReportingUnitLevel" integer NOT NULL,
    "PollClosingTime" timestamp without time zone NOT NULL,
    "Level" character varying(100) COLLATE pg_catalog."default" NOT NULL,
    "LastUpdated" timestamp with time zone NOT NULL,
    "PrecinctsReported" integer,
    "TotalPrecincts" integer,
    "EstimatedElectionVotePct" double precision,
    "VoteResultsType" character varying(50) COLLATE pg_catalog."default",
    "Candidate_1_ID" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "Candidate_1_VoteCount" integer NOT NULL,
    "Candidate_1_ElectionDayInPersonVotes" integer,
    "Candidate_1_EarlyInPersonVotes" integer,
    "Candidate_1_MailInVotes" integer,
    "Candidate_1_EarlyVoteTotal" integer,
    "Candidate_1_VotePct" double precision NOT NULL,
    "Candidate_1_Winner" character varying(5) COLLATE pg_catalog."default",
    "Candidate_2_ID" character varying(50) COLLATE pg_catalog."default",
    "Candidate_2_VoteCount" integer,
    "Candidate_2_ElectionDayInPersonVotes" integer,
    "Candidate_2_EarlyInPersonVotes" integer,
    "Candidate_2_MailInVotes" integer,
    "Candidate_2_EarlyVoteTotal" integer,
    "Candidate_2_VotePct" double precision,
    "Candidate_3_ID" character varying(50) COLLATE pg_catalog."default",
    "Candidate_3_VoteCount" integer,
    "Candidate_3_ElectionDayInPersonVotes" integer,
    "Candidate_3_EarlyInPersonVotes" integer,
    "Candidate_3_MailInVotes" integer,
    "Candidate_3_EarlyVoteTotal" integer,
    "Candidate_3_VotePct" double precision,
    "RAW_AP_DATA_HASH" character varying(1000) COLLATE pg_catalog."default" NOT NULL,
    "DateUploaded" timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT "2026_Race_DTL_pkey" PRIMARY KEY ("ID"),
    CONSTRAINT "ApDataHashUnique" UNIQUE ("RAW_AP_DATA_HASH"),
    CONSTRAINT "Data_Hash_Unique" UNIQUE ("RAW_AP_DATA_HASH")
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public."RaceProgress"
    OWNER to postgres;

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "ID"
    SET (pg_attver=38229512);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "UUID"
    SET (pg_attver=38229512);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "RaceID"
    SET (pg_attver=38229512);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "StatePostal"
    SET (pg_attver=38229512);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "StateName"
    SET (pg_attver=38229512);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "RegisteredVoters"
    SET (pg_attver=38229512);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "RaceCallDateTime"
    SET (pg_attver=38229512);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "ReportingUnitID"
    SET (pg_attver=38229512);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "ReportingUnitLevel"
    SET (pg_attver=38229512);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "PollClosingTime"
    SET (pg_attver=38229512);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Level"
    SET (pg_attver=38229512);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "LastUpdated"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "PrecinctsReported"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "TotalPrecincts"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "EstimatedElectionVotePct"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "VoteResultsType"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_1_ID"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_1_VoteCount"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_1_ElectionDayInPersonVotes"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_1_EarlyInPersonVotes"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_1_MailInVotes"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_1_EarlyVoteTotal"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_1_VotePct"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_1_Winner"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_2_ID"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_2_VoteCount"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_2_ElectionDayInPersonVotes"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_2_EarlyInPersonVotes"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_2_MailInVotes"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_2_EarlyVoteTotal"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_2_VotePct"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_3_ID"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_3_VoteCount"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_3_ElectionDayInPersonVotes"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_3_EarlyInPersonVotes"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_3_MailInVotes"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_3_EarlyVoteTotal"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "Candidate_3_VotePct"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "RAW_AP_DATA_HASH"
    SET (pg_attver=25566499568);

ALTER TABLE IF EXISTS public."RaceProgress"
    ALTER COLUMN "DateUploaded"
    SET (pg_attver=25566499568);
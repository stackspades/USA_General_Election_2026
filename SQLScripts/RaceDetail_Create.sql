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
    "DateUploaded" timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT "RaceDetail_pkey" PRIMARY KEY ("RaceDetail_ID")
)

TABLESPACE pg_default;

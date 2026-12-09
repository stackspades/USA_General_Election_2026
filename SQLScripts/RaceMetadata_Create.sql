CREATE TABLE IF NOT EXISTS public."RaceMetadata"
(
    "ID" serial NOT NULL,
    "UUID" uuid NOT NULL DEFAULT uuidv4(),
    "RaceID" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "EventID" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "RaceType" character varying(100) COLLATE pg_catalog."default" NOT NULL,
    "RaceTypeID" character varying(10) COLLATE pg_catalog."default" NOT NULL,
    "TabulationStatus" character varying(200) COLLATE pg_catalog."default" NOT NULL,
    "RaceCallStatus" character varying(200) COLLATE pg_catalog."default" NOT NULL,
    "OfficeID" character varying(5) COLLATE pg_catalog."default" NOT NULL,
    "OfficeName" character varying(100) COLLATE pg_catalog."default" NOT NULL,
    "ElectionDate" date NOT NULL,
    "StatePostal" character varying(10) COLLATE pg_catalog."default" NOT NULL,
    "IsCertified" boolean NOT NULL,
    "TotalRegisteredVoters" integer,
    "ExpectedVoteCount" integer,
    "TotalVoteCount" integer,
    "DateCreated" timestamp with time zone NOT NULL,
    "DateLastModified" timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT "Race_HDR_pkey" PRIMARY KEY ("ID"),
    CONSTRAINT "RaceID" UNIQUE NULLS NOT DISTINCT ("RaceID")
)

TABLESPACE pg_default;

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
    "DateCreated" timestamp without time zone NOT NULL,
    "DateLastModified" timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT "Race_HDR_pkey" PRIMARY KEY ("ID"),
    CONSTRAINT "RaceID" UNIQUE NULLS NOT DISTINCT ("RaceID")
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public."RaceMetadata"
    OWNER to postgres;

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "ID"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "UUID"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "RaceID"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "EventID"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "RaceType"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "RaceTypeID"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "TabulationStatus"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "RaceCallStatus"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "OfficeID"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "OfficeName"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "ElectionDate"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "StatePostal"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "IsCertified"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "TotalRegisteredVoters"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "ExpectedVoteCount"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "TotalVoteCount"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "DateCreated"
    SET (pg_attver=38297200);

ALTER TABLE IF EXISTS public."RaceMetadata"
    ALTER COLUMN "DateLastModified"
    SET (pg_attver=38297200);
-- Index: fki_RaceID_fk

-- DROP INDEX IF EXISTS public."fki_RaceID_fk";

CREATE INDEX IF NOT EXISTS "fki_RaceID_fk"
    ON public."RaceMetadata" USING btree
    ("RaceID" COLLATE pg_catalog."default" ASC NULLS LAST)
;

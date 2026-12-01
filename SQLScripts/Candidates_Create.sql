CREATE TABLE IF NOT EXISTS public."Candidates"
(
    "ID" bigserial NOT NULL,
    "UUID" uuid NOT NULL DEFAULT uuidv4(),
    "ClientID" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "RaceID" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "FirstName" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "LastName" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "Party" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "DateCreated" timestamp without time zone NOT NULL DEFAULT now(),
    "DateLastModified" timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT "Candidates_pkey" PRIMARY KEY ("ID"),
    CONSTRAINT "ClientID_Unique" UNIQUE ("ClientID")
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public."Candidates"
    OWNER to postgres;

ALTER TABLE IF EXISTS public."Candidates"
    ALTER COLUMN "ID"
    SET (pg_attver=38274736);

ALTER TABLE IF EXISTS public."Candidates"
    ALTER COLUMN "UUID"
    SET (pg_attver=38274736);

ALTER TABLE IF EXISTS public."Candidates"
    ALTER COLUMN "ClientID"
    SET (pg_attver=38274736);

ALTER TABLE IF EXISTS public."Candidates"
    ALTER COLUMN "RaceID"
    SET (pg_attver=38274736);

ALTER TABLE IF EXISTS public."Candidates"
    ALTER COLUMN "FirstName"
    SET (pg_attver=38274736);

ALTER TABLE IF EXISTS public."Candidates"
    ALTER COLUMN "LastName"
    SET (pg_attver=38274736);

ALTER TABLE IF EXISTS public."Candidates"
    ALTER COLUMN "Party"
    SET (pg_attver=38274736);

ALTER TABLE IF EXISTS public."Candidates"
    ALTER COLUMN "DateCreated"
    SET (pg_attver=38274736);

ALTER TABLE IF EXISTS public."Candidates"
    ALTER COLUMN "DateLastModified"
    SET (pg_attver=38274736);

CREATE TABLE IF NOT EXISTS public."Candidates"
(
    "ID" bigserial NOT NULL,
    "UUID" uuid NOT NULL DEFAULT uuidv4(),
    "ClientID" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "RaceID" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "FirstName" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "LastName" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "Party" character varying(50) COLLATE pg_catalog."default" NOT NULL,
    "DateCreated" timestamp with time zone NOT NULL DEFAULT now(),
    "DateLastModified" timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT "Candidates_pkey" PRIMARY KEY ("ID"),
    CONSTRAINT "ClientID_Unique" UNIQUE ("ClientID")
)

TABLESPACE pg_default;

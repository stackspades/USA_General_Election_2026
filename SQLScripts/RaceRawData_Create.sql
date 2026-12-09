CREATE TABLE IF NOT EXISTS public."RacesRawData"
(
    "ID" serial NOT NULL,
    "UUID" uuid NOT NULL DEFAULT uuidv7(),
    "DataType" character varying(25) COLLATE pg_catalog."default" NOT NULL,
    "RawData" json NOT NULL,
    "RawDataHash" character varying(100) COLLATE pg_catalog."default" NOT NULL,
    "DateUploaded" timestamp with time zone NOT NULL,
    CONSTRAINT "RacesRawData2_pkey" PRIMARY KEY ("ID"),
    CONSTRAINT "RawDataUniqueUUID" UNIQUE ("UUID")
)

TABLESPACE pg_default;

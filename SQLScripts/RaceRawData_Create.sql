CREATE TABLE IF NOT EXISTS public."RacesRawData"
(
    "ID" serial NOT NULL,
    "UUID" uuid NOT NULL DEFAULT uuidv4(),
    "DataType" character varying(25) COLLATE pg_catalog."default" NOT NULL,
    "DataCompressedBytes" bytea NOT NULL,
    "DataSha256Hash" character varying(100) COLLATE pg_catalog."default" NOT NULL,
    "DateUploaded" timestamp with time zone NOT NULL,
    CONSTRAINT "RacesRawData_pkey" PRIMARY KEY ("ID"),
    CONSTRAINT "DataHashUnique" UNIQUE ("DataSha256Hash"),
    CONSTRAINT "UniqueUUID" UNIQUE ("UUID")
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public."RacesRawData"
    OWNER to postgres;

ALTER TABLE IF EXISTS public."RacesRawData"
    ALTER COLUMN "ID"
    SET (pg_attver=25705385880);

ALTER TABLE IF EXISTS public."RacesRawData"
    ALTER COLUMN "UUID"
    SET (pg_attver=25705385880);

ALTER TABLE IF EXISTS public."RacesRawData"
    ALTER COLUMN "DataType"
    SET (pg_attver=25705385880);

ALTER TABLE IF EXISTS public."RacesRawData"
    ALTER COLUMN "DataCompressedBytes"
    SET (pg_attver=25705385880);

ALTER TABLE IF EXISTS public."RacesRawData"
    ALTER COLUMN "DataSha256Hash"
    SET (pg_attver=25705385880);

ALTER TABLE IF EXISTS public."RacesRawData"
    ALTER COLUMN "DateUploaded"
    SET (pg_attver=25705385880);
CREATE OR REPLACE PROCEDURE public."RaceRawData_Insert"(
	IN "p_DataType" character varying,
	IN "p_DataCompressedBytes" bytea,
	IN "p_DataSha256Hash" character varying)
LANGUAGE 'plpgsql'
AS $BODY$
DECLARE 
	v_ID int;
	v_Now timestamptz;
BEGIN
	v_NOW := NOW();
	SELECT "ID" INTO v_ID
		FROM public."RacesRawData" AS r
		WHERE 
			r."DataSha256Hash"="p_DataSha256Hash"
		LIMIT 1;

	IF v_ID IS NULL THEN
		INSERT INTO public."RacesRawData" (
			"DataType",
			"DataCompressedBytes",
			"DataSha256Hash",
			"DateUploaded"
		)
		VALUES(
			"p_DataType",
			"p_DataCompressedBytes",
			"p_DataSha256Hash",
			v_NOW
		);
	END IF;
END;
$BODY$;
ALTER PROCEDURE public."RaceRawData_Insert"(character varying, bytea, character varying)
    OWNER TO postgres;


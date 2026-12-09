CREATE OR REPLACE PROCEDURE public."RaceRawData_Insert"(
	IN "p_DataType" character varying,
	IN "p_RawData" json,
	IN "p_RawDataHash" character varying)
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
			r."RawDataHash"="p_RawDataHash"
		LIMIT 1;

	IF v_ID IS NULL THEN
		INSERT INTO public."RacesRawData" (
			"DataType",
			"RawData",
			"RawDataHash",
			"DateUploaded"
		)
		VALUES(
			"p_DataType",
			"p_RawData",
			"p_RawDataHash",
			v_NOW
		);
	END IF;
END;
$BODY$;
ALTER PROCEDURE public."RaceRawData_Insert"(character varying, json, character varying)
    OWNER TO postgres;


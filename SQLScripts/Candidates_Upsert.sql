CREATE OR REPLACE PROCEDURE public."Candidates_Upsert"(
	IN "p_ClientID" character varying,
	IN "p_RaceID" character varying,
	IN "p_FirstName" character varying,
	IN "p_LastName" character varying,
	IN "p_Party" character varying)
LANGUAGE 'plpgsql'
AS $BODY$
DECLARE 
	v_ID bigint;
	v_Now timestamp;
BEGIN
	v_NOW := NOW() AT TIME ZONE 'UTC';
	SELECT "ID" INTO v_ID
		FROM public."Candidates" AS c
		WHERE 
			c."ClientID"="p_ClientID"
		LIMIT 1;

	IF v_ID IS NULL THEN
		INSERT INTO public."Candidates"(
			"ClientID", 
			"RaceID",
			"FirstName", 
			"LastName", 
			"Party", 
			"DateCreated", 
			"DateLastModified"
		)
		VALUES (
			"p_ClientID",
			"p_RaceID",
			"p_FirstName", 
			"p_LastName", 
			"p_Party", 
			v_Now,
			v_Now
		);
	ELSE
		UPDATE public."Candidates" AS c
			SET 
				"RaceID"=COALESCE("p_RaceID",c."RaceID"),
				"FirstName"=COALESCE("p_FirstName",c."FirstName"),
				"LastName"=COALESCE("p_LastName",c."LastName"),
				"Party"=COALESCE("p_Party",c."Party"),
				"DateLastModified"=v_Now
			WHERE 
				c."ID"=v_ID;
	END IF;
END;
$BODY$;
ALTER PROCEDURE public."Candidates_Upsert"(character varying, character varying, character varying, character varying, character varying)
    OWNER TO postgres;

GRANT EXECUTE ON PROCEDURE public."Candidates_Upsert"(character varying, character varying, character varying, character varying, character varying) TO PUBLIC;

GRANT EXECUTE ON PROCEDURE public."Candidates_Upsert"(character varying, character varying, character varying, character varying, character varying) TO mpowers, postgres WITH GRANT OPTION;


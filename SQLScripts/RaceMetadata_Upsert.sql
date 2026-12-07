CREATE OR REPLACE PROCEDURE public."RaceMetadata_Upsert"(
	IN "p_RaceID" character varying,
	IN "p_EventID" character varying,
	IN "p_RaceType" character varying,
	IN "p_RaceTypeID" character varying,
	IN "p_TabulationStatus" character varying,
	IN "p_RaceCallStatus" character varying,
	IN "p_OfficeID" character varying,
	IN "p_OfficeName" character varying,
	IN "p_ElectionDate" date,
	IN "p_StatePostal" character varying,
	IN "p_IsCertified" boolean,
	IN "p_TotalRegisteredVoters" integer,
	IN "p_ExpectedVoteCount" integer,
	IN "p_TotalVoteCount" integer)
LANGUAGE 'plpgsql'
AS $BODY$
DECLARE 
	v_ID integer; 
	v_NOW timestamp;
BEGIN
	v_NOW := NOW() AT TIME ZONE 'UTC';
	SELECT "ID" INTO v_ID
		FROM public."RaceMetadata"
		WHERE
			"RaceID" = "p_RaceID";
			
	IF v_ID IS NOT NULL THEN
		UPDATE public."RaceMetadata"
			SET 
				"EventID"=COALESCE("p_EventID","EventID"), 
				"RaceType"=COALESCE("p_RaceType","RaceType"), 
				"RaceTypeID"=COALESCE("p_RaceTypeID","RaceTypeID"), 
				"TabulationStatus"=COALESCE("p_TabulationStatus","TabulationStatus"), 
				"RaceCallStatus"=COALESCE("p_RaceCallStatus","RaceCallStatus"), 
				"OfficeID"=COALESCE("p_OfficeID","OfficeID"), 
				"OfficeName"=COALESCE("p_OfficeName","OfficeName"), 
				"ElectionDate"=COALESCE("p_ElectionDate","ElectionDate"), 
				"StatePostal"=COALESCE("p_StatePostal","StatePostal"), 
				"IsCertified"=COALESCE("p_IsCertified","IsCertified"), 
				"TotalRegisteredVoters"=COALESCE("p_TotalRegisteredVoters","TotalRegisteredVoters"), 
				"ExpectedVoteCount"=COALESCE("p_ExpectedVoteCount","ExpectedVoteCount"), 
				"TotalVoteCount"=COALESCE("p_TotalVoteCount","TotalVoteCount"), 
				"DateLastModified"=v_NOW
			WHERE "ID" = v_ID;
	ELSE 
		INSERT INTO public."RaceMetadata"(
			"RaceID", 
			"EventID", 
			"RaceType", 
			"RaceTypeID", 
			"TabulationStatus", 
			"RaceCallStatus", 
			"OfficeID", 
			"OfficeName", 
			"ElectionDate", 
			"StatePostal", 
			"IsCertified", 
			"TotalRegisteredVoters", 
			"ExpectedVoteCount", 
			"TotalVoteCount", 
			"DateCreated", 
			"DateLastModified"
		)
		VALUES (
			"p_RaceID", 
			"p_EventID", 
			"p_RaceType", 
			"p_RaceTypeID", 
			"p_TabulationStatus", 
			"p_RaceCallStatus", 
			"p_OfficeID", 
			"p_OfficeName", 
			"p_ElectionDate", 
			"p_StatePostal", 
			"p_IsCertified", 
			"p_TotalRegisteredVoters", 
			"p_ExpectedVoteCount", 
			"p_TotalVoteCount", 
			v_NOW, 
			v_NOW
		);
	END IF;
END
$BODY$;
ALTER PROCEDURE public."RaceMetadata_Upsert"(character varying, character varying, character varying, character varying, character varying, character varying, character varying, character varying, date, character varying, boolean, integer, integer, integer)
    OWNER TO postgres;

GRANT EXECUTE ON PROCEDURE public."RaceMetadata_Upsert"(character varying, character varying, character varying, character varying, character varying, character varying, character varying, character varying, date, character varying, boolean, integer, integer, integer) TO mpowers, postgres WITH GRANT OPTION;

REVOKE ALL ON PROCEDURE public."RaceMetadata_Upsert"(character varying, character varying, character varying, character varying, character varying, character varying, character varying, character varying, date, character varying, boolean, integer, integer, integer) FROM PUBLIC;

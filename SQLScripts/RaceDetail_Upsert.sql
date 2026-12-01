CREATE OR REPLACE PROCEDURE public."RaceDetail_Upsert"(
	IN "p_RaceID" character varying,
	IN "p_StatePostal" character varying,
	IN "p_ReportingUnitName" character varying,
	IN "p_ReportingUnitID" character varying,
	IN "p_PollClosingTime" timestamp without time zone,
	IN "p_LastUpdated" timestamp without time zone,
	IN "p_Candidate1ID" character varying,
	IN "p_Candidate1VoteCount" integer,
	IN "p_Candidate1VotePct" double precision,
	IN "p_Candidate2ID" character varying,
	IN "p_Candidate2VoteCount" integer,
	IN "p_Candidate2VotePct" double precision,
	IN "p_Candidate3ID" character varying,
	IN "p_Candidate3VoteCount" integer,
	IN "p_Candidate3VotePct" double precision,
	IN "p_ApDataHASH" character varying)
LANGUAGE 'plpgsql'
AS $BODY$
DECLARE 
	v_ID BIGINT;
	v_Now TIMESTAMP;

BEGIN
	v_Now := NOW();
	SELECT "RaceDetail_ID" INTO v_ID
		FROM public."RaceDetail"
		WHERE
		    "ApDataHASH" IS NOT DISTINCT FROM "p_ApDataHASH"
		    OR (
		        "RaceID" IS NOT DISTINCT FROM "p_RaceID"
				AND "ReportingUnitName" IS NOT DISTINCT FROM "p_ReportingUnitName"
		        AND "Candidate1ID" IS NOT DISTINCT FROM "p_Candidate1ID"
		        AND "Candidate1VoteCount" IS NOT DISTINCT FROM "p_Candidate1VoteCount"
		        AND "Candidate1VotePct" IS NOT DISTINCT FROM "p_Candidate1VotePct"
				AND "Candidate2ID" IS NOT DISTINCT FROM "p_Candidate2ID"
		        AND "Candidate2VoteCount" IS NOT DISTINCT FROM "p_Candidate2VoteCount"
		        AND "Candidate2VotePct" IS NOT DISTINCT FROM "p_Candidate2VotePct"
		    )
		LIMIT 1;

	IF (v_ID IS NULL) THEN
		INSERT INTO public."RaceDetail"(
			"RaceID", 
			"StatePostal", 
			"ReportingUnitName", 
			"ReportingUnitID", 
			"PollClosingTime", 
			"LastUpdated", 
			"Candidate1ID", 
			"Candidate1VoteCount", 
			"Candidate1VotePct", 
			"Candidate2ID", 
			"Candidate2VoteCount", 
			"Candidate2VotePct", 
			"Candidate3ID", 
			"Candidate3VoteCount", 
			"Candidate3VotePct", 
			"ApDataHASH", 
			"DateUploaded"
		)
		VALUES (
			"p_RaceID", 
			"p_StatePostal", 
			"p_ReportingUnitName", 
			"p_ReportingUnitID", 
			"p_PollClosingTime", 
			"p_LastUpdated", 
			"p_Candidate1ID", 
			"p_Candidate1VoteCount", 
			"p_Candidate1VotePct", 
			"p_Candidate2ID", 
			"p_Candidate2VoteCount", 
			"p_Candidate2VotePct", 
			"p_Candidate3ID", 
			"p_Candidate3VoteCount", 
			"p_Candidate3VotePct", 
			"p_ApDataHASH", 
			v_Now
		);	
	ELSE
		UPDATE public."RaceDetail" AS r
			SET 
				"RaceID"=COALESCE("p_RaceID",r."RaceID"), 
				"StatePostal"=COALESCE("p_StatePostal",r."StatePostal"), 
				"ReportingUnitName"=COALESCE("p_ReportingUnitName",r."ReportingUnitName"), 
				"ReportingUnitID"=COALESCE("p_ReportingUnitID",r."ReportingUnitID"), 
				"PollClosingTime"=COALESCE("p_PollClosingTime",r."PollClosingTime"), 
				"LastUpdated"=COALESCE("p_LastUpdated",r."LastUpdated"), 
				"Candidate1ID"=COALESCE("p_Candidate1ID",r."Candidate1ID"), 
				"Candidate1VoteCount"=COALESCE("p_Candidate1VoteCount",r."Candidate1VoteCount"), 
				"Candidate1VotePct"=COALESCE("p_Candidate1VotePct",r."Candidate1VotePct"), 
				"Candidate2ID"=COALESCE("p_Candidate2ID",r."Candidate2ID"), 
				"Candidate2VoteCount"=COALESCE("p_Candidate2VoteCount",r."Candidate2VoteCount"), 
				"Candidate2VotePct"=COALESCE("p_Candidate2VotePct",r."Candidate2VotePct"), 
				"Candidate3ID"=COALESCE("p_Candidate3ID",r."Candidate3ID"), 
				"Candidate3VoteCount"=COALESCE("p_Candidate3VoteCount",r."Candidate3VoteCount"), 
				"Candidate3VotePct"=COALESCE("p_Candidate3VotePct",r."Candidate3VotePct"), 
				"DateUploaded"=v_Now
			WHERE r."RaceDetail_ID"=v_ID;
	END IF;
END;
$BODY$;
ALTER PROCEDURE public."RaceDetail_Upsert"(character varying, character varying, character varying, character varying, timestamp without time zone, timestamp without time zone, character varying, integer, double precision, character varying, integer, double precision, character varying, integer, double precision, character varying)
    OWNER TO postgres;


CREATE OR REPLACE PROCEDURE public."RaceProgress_Upsert"(
	IN "p_RaceID" character varying,
	IN "p_StatePostal" character varying,
	IN "p_StateName" character varying,
	IN "p_RegisteredVoters" integer,
	IN "p_RaceCallDateTime" timestamp without time zone,
	IN "p_ReportingUnitID" character varying,
	IN "p_ReportingUnitLevel" integer,
	IN "p_PollClosingTime" timestamp without time zone,
	IN "p_Level" character varying,
	IN "p_LastUpdated" timestamp without time zone,
	IN "p_PrecinctsReported" integer,
	IN "p_TotalPrecincts" integer,
	IN "p_EstimatedElectionVotePct" double precision,
	IN "p_VoteResultsType" character varying,
	IN "p_Candidate_1_ID" character varying,
	IN "p_Candidate_1_VoteCount" integer,
	IN "p_Candidate_1_ElectionDayInPersonVotes" integer,
	IN "p_Candidate_1_EarlyInPersonVotes" integer,
	IN "p_Candidate_1_MailInVotes" integer,
	IN "p_Candidate_1_EarlyVoteTotal" integer,
	IN "p_Candidate_1_VotePct" double precision,
	IN "p_Candidate_1_Winner" character varying,
	IN "p_Candidate_2_ID" character varying,
	IN "p_Candidate_2_VoteCount" integer,
	IN "p_Candidate_2_ElectionDayInPersonVotes" integer,
	IN "p_Candidate_2_EarlyInPersonVotes" integer,
	IN "p_Candidate_2_MailInVotes" integer,
	IN "p_Candidate_2_EarlyVoteTotal" integer,
	IN "p_Candidate_2_VotePct" double precision,
	IN "p_Candidate_3_ID" character varying,
	IN "p_Candidate_3_VoteCount" integer,
	IN "p_Candidate_3_ElectionDayInPersonVotes" integer,
	IN "p_Candidate_3_EarlyInPersonVotes" integer,
	IN "p_Candidate_3_MailInVotes" integer,
	IN "p_Candidate_3_EarlyVoteTotal" integer,
	IN "p_Candidate_3_VotePct" double precision,
	IN "p_RAW_AP_DATA_HASH" character varying)
LANGUAGE 'plpgsql'
AS $BODY$
DECLARE 
	v_ID integer;
	v_Now Timestamp;

BEGIN
	v_Now := NOW();
	SELECT "ID" INTO v_ID
		FROM public."RaceProgress"
		WHERE
		    "RAW_AP_DATA_HASH" IS NOT DISTINCT FROM "p_RAW_AP_DATA_HASH"
		    OR (
		        "RaceID" IS NOT DISTINCT FROM "p_RaceID"
				AND "RegisteredVoters" IS NOT DISTINCT FROM "p_RegisteredVoters"
		        AND "Candidate_1_ID" IS NOT DISTINCT FROM "p_Candidate_1_ID"
		        AND "Candidate_1_VoteCount" IS NOT DISTINCT FROM "p_Candidate_1_VoteCount"
		        AND "Candidate_1_VotePct" IS NOT DISTINCT FROM "p_Candidate_1_VotePct"
		    )
		LIMIT 1;

	IF (v_ID IS NULL) THEN
		INSERT INTO public."RaceProgress"(
			"RaceID", 
			"StatePostal", 
			"StateName", 
			"RegisteredVoters", 
			"RaceCallDateTime", 
			"ReportingUnitID", 
			"ReportingUnitLevel", 
			"PollClosingTime", 
			"Level", 
			"LastUpdated", 
			"PrecinctsReported", 
			"TotalPrecincts", 
			"EstimatedElectionVotePct", 
			"VoteResultsType", 
			"Candidate_1_ID", 
			"Candidate_1_VoteCount", 
			"Candidate_1_ElectionDayInPersonVotes", 
			"Candidate_1_EarlyInPersonVotes", 
			"Candidate_1_MailInVotes", 
			"Candidate_1_EarlyVoteTotal", 
			"Candidate_1_VotePct", 
			"Candidate_1_Winner", 
			"Candidate_2_ID", 
			"Candidate_2_VoteCount", 
			"Candidate_2_ElectionDayInPersonVotes", 
			"Candidate_2_EarlyInPersonVotes", 
			"Candidate_2_MailInVotes", 
			"Candidate_2_EarlyVoteTotal", 
			"Candidate_2_VotePct", 
			"Candidate_3_ID", 
			"Candidate_3_VoteCount", 
			"Candidate_3_ElectionDayInPersonVotes", 
			"Candidate_3_EarlyInPersonVotes", 
			"Candidate_3_MailInVotes", 
			"Candidate_3_EarlyVoteTotal", 
			"Candidate_3_VotePct", 
			"RAW_AP_DATA_HASH", 
			"DateUploaded"
		)
		VALUES (
			"p_RaceID", 
			"p_StatePostal", 
			"p_StateName", 
			"p_RegisteredVoters", 
			"p_RaceCallDateTime", 
			"p_ReportingUnitID", 
			"p_ReportingUnitLevel", 
			"p_PollClosingTime", 
			"p_Level", 
			"p_LastUpdated", 
			"p_PrecinctsReported", 
			"p_TotalPrecincts", 
			"p_EstimatedElectionVotePct", 
			"p_VoteResultsType", 
			"p_Candidate_1_ID", 
			"p_Candidate_1_VoteCount", 
			"p_Candidate_1_ElectionDayInPersonVotes", 
			"p_Candidate_1_EarlyInPersonVotes", 
			"p_Candidate_1_MailInVotes", 
			"p_Candidate_1_EarlyVoteTotal", 
			"p_Candidate_1_VotePct", 
			"p_Candidate_1_Winner", 
			"p_Candidate_2_ID", 
			"p_Candidate_2_VoteCount", 
			"p_Candidate_2_ElectionDayInPersonVotes", 
			"p_Candidate_2_EarlyInPersonVotes", 
			"p_Candidate_2_MailInVotes", 
			"p_Candidate_2_EarlyVoteTotal", 
			"p_Candidate_2_VotePct", 
			"p_Candidate_3_ID", 
			"p_Candidate_3_VoteCount", 
			"p_Candidate_3_ElectionDayInPersonVotes", 
			"p_Candidate_3_EarlyInPersonVotes", 
			"p_Candidate_3_MailInVotes", 
			"p_Candidate_3_EarlyVoteTotal", 
			"p_Candidate_3_VotePct", 
			"p_RAW_AP_DATA_HASH",
			v_Now
		);	
	ELSE
		UPDATE public."RaceProgress" AS r
			SET 
				"RaceID"=COALESCE("p_RaceID",r."RaceID"), 
				"StatePostal"=COALESCE("p_StatePostal",r."StatePostal"), 
				"StateName"=COALESCE("p_StateName",r."StateName"), 
				"RegisteredVoters"=COALESCE("p_RegisteredVoters",r."RegisteredVoters"), 
				"RaceCallDateTime"=COALESCE("p_RaceCallDateTime",r."RaceCallDateTime"), 
				"ReportingUnitID"=COALESCE("p_ReportingUnitID",r."ReportingUnitID"), 
				"ReportingUnitLevel"=COALESCE("p_ReportingUnitLevel",r."ReportingUnitLevel"), 
				"PollClosingTime"=COALESCE("p_PollClosingTime",r."PollClosingTime"), 
				"Level"=COALESCE("p_Level",r."Level"), 
				"LastUpdated"=COALESCE("p_LastUpdated",r."LastUpdated"), 
				"PrecinctsReported"=COALESCE("p_PrecinctsReported",r."PrecinctsReported"), 
				"TotalPrecincts"=COALESCE("p_TotalPrecincts",r."TotalPrecincts"), 
				"EstimatedElectionVotePct"=COALESCE("p_EstimatedElectionVotePct",r."EstimatedElectionVotePct"), 
				"VoteResultsType"=COALESCE("p_VoteResultsType",r."VoteResultsType"), 
				"Candidate_1_ID"=COALESCE("p_Candidate_1_ID",r."Candidate_1_ID"), 
				"Candidate_1_VoteCount"=COALESCE("p_Candidate_1_VoteCount",r."Candidate_1_VoteCount"), 
				"Candidate_1_ElectionDayInPersonVotes"=COALESCE("p_Candidate_1_ElectionDayInPersonVotes",r."Candidate_1_ElectionDayInPersonVotes"), 
				"Candidate_1_EarlyInPersonVotes"=COALESCE("p_Candidate_1_EarlyInPersonVotes",r."Candidate_1_EarlyInPersonVotes"), 
				"Candidate_1_MailInVotes"=COALESCE("p_Candidate_1_MailInVotes",r."Candidate_1_MailInVotes"), 
				"Candidate_1_EarlyVoteTotal"=COALESCE("p_Candidate_1_EarlyVoteTotal",r."Candidate_1_EarlyVoteTotal"), 
				"Candidate_1_VotePct"=COALESCE("p_Candidate_1_VotePct",r."Candidate_1_VotePct"), 
				"Candidate_1_Winner"=COALESCE("p_Candidate_1_Winner",r."Candidate_1_Winner"), 
				"Candidate_2_ID"=COALESCE("p_Candidate_2_ID",r."Candidate_2_ID"), 
				"Candidate_2_VoteCount"=COALESCE("p_Candidate_2_VoteCount",r."Candidate_2_VoteCount"), 
				"Candidate_2_ElectionDayInPersonVotes"=COALESCE("p_Candidate_2_ElectionDayInPersonVotes",r."Candidate_2_ElectionDayInPersonVotes"), 
				"Candidate_2_EarlyInPersonVotes"=COALESCE("p_Candidate_2_EarlyInPersonVotes",r."Candidate_2_EarlyInPersonVotes"), 
				"Candidate_2_MailInVotes"=COALESCE("p_Candidate_2_MailInVotes",r."Candidate_2_MailInVotes"), 
				"Candidate_2_EarlyVoteTotal"=COALESCE("p_Candidate_2_EarlyVoteTotal",r."Candidate_2_EarlyVoteTotal"), 
				"Candidate_2_VotePct"=COALESCE("p_Candidate_2_VotePct",r."Candidate_2_VotePct"), 
				"Candidate_3_ID"=COALESCE("p_Candidate_3_ID",r."Candidate_3_ID"), 
				"Candidate_3_VoteCount"=COALESCE("p_Candidate_3_VoteCount",r."Candidate_3_VoteCount"), 
				"Candidate_3_ElectionDayInPersonVotes"=COALESCE("p_Candidate_3_ElectionDayInPersonVotes",r."Candidate_3_ElectionDayInPersonVotes"), 
				"Candidate_3_EarlyInPersonVotes"=COALESCE("p_Candidate_3_EarlyInPersonVotes",r."Candidate_3_EarlyInPersonVotes"), 
				"Candidate_3_MailInVotes"=COALESCE("p_Candidate_3_MailInVotes",r."Candidate_3_MailInVotes"), 
				"Candidate_3_EarlyVoteTotal"=COALESCE("p_Candidate_3_EarlyVoteTotal",r."Candidate_3_EarlyVoteTotal"), 
				"Candidate_3_VotePct"=COALESCE("p_Candidate_3_VotePct",r."Candidate_3_VotePct"), 
				"DateUploaded"=v_Now
			WHERE r."ID"=v_ID;
	END IF;
END;
$BODY$;
ALTER PROCEDURE public."RaceProgress_Upsert"(character varying, character varying, character varying, integer, timestamp without time zone, character varying, integer, timestamp without time zone, character varying, timestamp without time zone, integer, integer, double precision, character varying, character varying, integer, integer, integer, integer, integer, double precision, character varying, character varying, integer, integer, integer, integer, integer, double precision, character varying, integer, integer, integer, integer, integer, double precision, character varying)
    OWNER TO postgres;


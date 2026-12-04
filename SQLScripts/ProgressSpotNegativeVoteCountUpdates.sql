SELECT 
	Previous_Candidate_1_ID, Candidate_1_VoteCount_CHANGE,
	Previous_Candidate_2_ID, Candidate_2_VoteCount_CHANGE,
	Previous_Candidate_3_ID, Candidate_3_VoteCount_CHANGE, *
	FROM (
		SELECT *, 
			LAG("RaceID") OVER (ORDER BY "ID") AS Previous_RaceID,
			LAG("Candidate_1_ID") OVER (ORDER BY "ID") AS Previous_Candidate_1_ID,
			"Candidate_1_VoteCount" - LAG("Candidate_1_VoteCount") OVER (ORDER BY "ID") AS Candidate_1_VoteCount_CHANGE,
			LAG("Candidate_2_ID") OVER (ORDER BY "ID") AS Previous_Candidate_2_ID,
			"Candidate_2_VoteCount" - LAG("Candidate_2_VoteCount") OVER (ORDER BY "ID") AS Candidate_2_VoteCount_CHANGE,
			LAG("Candidate_3_ID") OVER (ORDER BY "ID") AS Previous_Candidate_3_ID,
			"Candidate_3_VoteCount" - LAG("Candidate_3_VoteCount") OVER (ORDER BY "ID") AS Candidate_3_VoteCount_CHANGE
			FROM public."RaceProgress"
			-- WHERE 
			-- 	"RaceID"=LAG("Race")
			ORDER BY 
				"RaceID","ID" ASC 
	)
	WHERE
		"RaceID" = Previous_RaceID AND
		(
			(
				Candidate_1_VoteCount_CHANGE < 0 AND
				"Candidate_1_ID" = Previous_Candidate_1_ID
			) OR
			(
				Candidate_2_VoteCount_CHANGE < 0 AND
				"Candidate_2_ID" = Previous_Candidate_2_ID
			) OR
			(
				Candidate_3_VoteCount_CHANGE < 0 AND
				"Candidate_3_ID" = Previous_Candidate_3_ID
			) 
		);

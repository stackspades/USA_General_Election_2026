
WITH RaceChanges AS (
    SELECT
        *,

        -- Previous race
        LAG("RaceID") OVER RaceWindow AS Previous_RaceID,

        -- Previous candidate IDs
        LAG("Candidate_1_ID") OVER RaceWindow AS Previous_Candidate_1_ID,
        LAG("Candidate_2_ID") OVER RaceWindow AS Previous_Candidate_2_ID,
        LAG("Candidate_3_ID") OVER RaceWindow AS Previous_Candidate_3_ID,

        -- Previous candidate vote counts
        LAG("Candidate_1_VoteCount") OVER RaceWindow AS Previous_Candidate_1_Votes,
        LAG("Candidate_2_VoteCount") OVER RaceWindow AS Previous_Candidate_2_Votes,
        LAG("Candidate_3_VoteCount") OVER RaceWindow AS Previous_Candidate_3_Votes

    FROM public."RaceProgress"

    WINDOW RaceWindow AS (
        PARTITION BY "RaceID"
        ORDER BY "ID"
    )
),

CandidateChanges AS (
    SELECT
        *,

        -- Current position vote changes
        "Candidate_1_VoteCount" - Previous_Candidate_1_Votes
            AS Candidate_1_VoteCount_CHANGE,

        "Candidate_2_VoteCount" - Previous_Candidate_2_Votes
            AS Candidate_2_VoteCount_CHANGE,

        "Candidate_3_VoteCount" - Previous_Candidate_3_Votes
            AS Candidate_3_VoteCount_CHANGE,

        -- Candidate 1: compare against all previous positions
        CASE
            WHEN "Candidate_1_ID" = Previous_Candidate_1_ID
                THEN Previous_Candidate_1_Votes
            WHEN "Candidate_1_ID" = Previous_Candidate_2_ID
                THEN Previous_Candidate_2_Votes
            WHEN "Candidate_1_ID" = Previous_Candidate_3_ID
                THEN Previous_Candidate_3_Votes
        END AS Candidate_1_Previous_Votes,

        -- Candidate 2: compare against all previous positions
        CASE
            WHEN "Candidate_2_ID" = Previous_Candidate_1_ID
                THEN Previous_Candidate_1_Votes
            WHEN "Candidate_2_ID" = Previous_Candidate_2_ID
                THEN Previous_Candidate_2_Votes
            WHEN "Candidate_2_ID" = Previous_Candidate_3_ID
                THEN Previous_Candidate_3_Votes
        END AS Candidate_2_Previous_Votes,

        -- Candidate 3: compare against all previous positions
        CASE
            WHEN "Candidate_3_ID" = Previous_Candidate_1_ID
                THEN Previous_Candidate_1_Votes
            WHEN "Candidate_3_ID" = Previous_Candidate_2_ID
                THEN Previous_Candidate_2_Votes
            WHEN "Candidate_3_ID" = Previous_Candidate_3_ID
                THEN Previous_Candidate_3_Votes
        END AS Candidate_3_Previous_Votes

    FROM RaceChanges
)

SELECT
    Previous_Candidate_1_ID,
    Previous_Candidate_2_ID,
    Previous_Candidate_3_ID,

    Previous_Candidate_1_Votes,
    Previous_Candidate_2_Votes,
    Previous_Candidate_3_Votes,

    Candidate_1_Previous_Votes,
    Candidate_2_Previous_Votes,
    Candidate_3_Previous_Votes,

    Candidate_1_VoteCount_CHANGE,
    Candidate_2_VoteCount_CHANGE,
    Candidate_3_VoteCount_CHANGE,

    *

FROM CandidateChanges

WHERE
    "RaceID" = Previous_RaceID

    AND
    (
        -- Candidate 1 lost votes
        (
            "Candidate_1_ID" IS NOT NULL
            AND Candidate_1_Previous_Votes IS NOT NULL
            AND "Candidate_1_VoteCount" < Candidate_1_Previous_Votes
        )

        OR

        -- Candidate 2 lost votes
        (
            "Candidate_2_ID" IS NOT NULL
            AND Candidate_2_Previous_Votes IS NOT NULL
            AND "Candidate_2_VoteCount" < Candidate_2_Previous_Votes
        )

        OR

        -- Candidate 3 lost votes
        (
            "Candidate_3_ID" IS NOT NULL
            AND Candidate_3_Previous_Votes IS NOT NULL
            AND "Candidate_3_VoteCount" < Candidate_3_Previous_Votes
        )
    )

ORDER BY "RaceID", "ID" ASC;

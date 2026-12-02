# AP Election Results Archiver

**Live election night data extraction and archival system for the 2026 U.S. General Election**

This project continuously polls Associated Press (AP) public election results endpoints on election night, extracts the most important fields (race metadata, candidate vote totals, precinct reporting, early/mail/in-person breakdowns, etc.), and stores them in a PostgreSQL database. The goal is to create a complete, timestamped historical archive of how the vote counts unfolded in real time — so that anyone can later “replay” election night from start to finish.

> This is a non-commercial, transparency-focused project. All code is open source. CSV snapshots of the database will be published so researchers, journalists, and the public can analyze the data themselves.

## Purpose

- Capture the live evolution of election results as they are reported after polls close
- Preserve granular details that are often lost once final certified results are published
- Enable historical analysis, visualization, and independent verification of how results developed over time
- Increase public transparency around election reporting

The project is free to use, modify, and redistribute. The original author will not pursue legal action against anyone who uses or builds upon this work, including for commercial purposes.

## How It Works

1. **Metadata** – Fetches national race metadata (office, race type, certification status, expected votes, etc.)
2. **Progress** – Fetches live national progress data (vote totals by candidate, precincts reporting, EEVP, early/mail/election-day breakdowns)
3. **Details** – Optionally fetches state-level or race-level detail files (controlled by `PRESIDENTIAL_DETAILS_ONLY`)
4. Data is upserted into PostgreSQL via stored procedures
5. The process loops every ~60 seconds (or longer if the previous cycle took longer) until the configured stop date

A content hash of the raw AP payload is stored so identical updates can be detected and ignored if desired.

## Data Sources

The script reads publicly available JSON files published by the Associated Press:

- `METADATA_LINK` → national metadata
- `PROGRESS_LINK` → national progress / results
- `DETAIL_LINK` → race-level detail files (state-specific)

Links are date-templated and automatically filled with the value of `ELECTION_DATE`.

## Requirements

- Python 3.12+
- PostgreSQL database with the following stored procedures:
    - `RaceMetadata_Upsert`
    - `RaceProgress_Upsert`
    - `Candidates_Upsert`
    - `RaceDetail_Upsert`
- Python packages (install via `pip`):
    - `psycopg2-binary`
    - `requests`
    - `python-dotenv`

## Configuration

All configuration is done through a `.env` file in the same directory as the script.

```
# Database
SQL_USERNAME="your_username"
SQL_PASSWORD="your_password"
HOST="localhost"
PORT="5432"
DATABASE="federal"

# Stored procedure names (schema-qualified)
METADATA_SP="public.\"RaceMetadata_Upsert\""
PROGRESS_SP="public.\"RaceProgress_Upsert\""
CANDIDATES_SP="public.\"Candidates_Upsert\""
DETAIL_SP="public.\"RaceDetail_Upsert\""

# Election settings
ELECTION_DATE="2026-11-03"
EXTRACTION_START_DATE="2026-11-01"
EXTRACTION_STOP_DATE="2027-01-01"
PRESIDENTIAL_DETAILS_ONLY="true"

# Logging
LOG_ABSOLUTE_PATH="/path/to/app.log"

# AP endpoints (date placeholders will be replaced automatically)
METADATA_LINK="https://interactives.apelections.org/election-results/data-live/****-**-**/results/national/metadata.json"
PROGRESS_LINK="https://interactives.apelections.org/election-results/data-live/****-**-**/results/national/progress.json"
DETAIL_LINK="https://interactives.apelections.org/election-results/data-live/****-**-**/results/races/**/***********/detail.json"
```

## Usage

1. Create and populate the `.env` file
2. Ensure the PostgreSQL stored procedures exist and match the expected signatures
3. Run the script:
  ```
  python ap.py
  ```

The script will:

- Wait until `EXTRACTION_START_DATE` if started early
- Continuously poll and upsert data until `EXTRACTION_STOP_DATE`
- Log activity (and errors) to the configured log file with daily rotation (90-day retention)

## Database Schema Expectations

The script expects four stored procedures that perform upserts. The parameter lists are hard-coded in the Python code. Key fields stored include:

- Race ID, office, state, certification status
- Registered voters, expected votes, total votes
- Precincts reporting / total precincts
- Estimated election vote percentage (EEVP)
- Per-candidate: vote totals, election-day in-person, early in-person, mail, early total, percentage, winner flag
- Raw AP payload hash (SHA3-512)
- Timestamps (last updated, poll closing, race call time)

## Rate Limiting & Robustness

- Respects HTTP 429 responses and logs the `Retry-After` header
- Uses a persistent `requests.Session`
- Full exception handling with traceback logging
- Automatic PostgreSQL rollback on error
- Minimum 10-second sleep between cycles (normally targets ~60 seconds)

## Open Source & Data Sharing

- All source code is publicly available
- CSV exports of the PostgreSQL tables will be published in this repository after election night
- Anyone is free to clone, run, modify, or republish this project or the resulting data
- No warranty is provided. Use at your own risk.

## Contact

Questions or issues can be directed to the contact address listed in the User-Agent header.

---

*This project exists solely to promote greater transparency in how election results are reported and archived.*

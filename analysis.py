import os
import re
import json
import logging
import psycopg2
import traceback
from psycopg2 import sql
from dotenv import load_dotenv
from datetime import datetime,timedelta
load_dotenv()
logger = logging.getLogger("ElectionAnalysisLogger")
logger.setLevel(logging.DEBUG)

class ProgressAnalysis:
    def __init__(self,race_id:str):
        self.race_id:str = race_id
        self.table_name = os.getenv("PROGRESS_TABLE")
        self.open_postgresql()
        self.get_progress_column_names()

    def get_progress_column_names(self):
        try:
            query:str = sql.SQL("""
                SELECT column_name
                    FROM information_schema.columns 
                    WHERE table_name = %s
            """)
            self.cursor.execute(query,(self.table_name,))
            columns:list[tuple] = self.cursor.fetchall()
            self.table_columns:list[str] = []
            for col in columns:
                self.table_columns.append(col[0])
        except:
            logger.error(f"""{datetime.now().isoformat()}|ERROR|Error in analysis.py in function get_progress_column_names. Official error: {traceback.format_exc().replace('\n', ' ')}""")

    def get_chronological_progress(self):
        try:
            query = sql.SQL("""
                SELECT *
                    FROM {}.{}
                    WHERE 
                        "RaceID" = %s
                    ORDER BY 
                        "RaceID", "ID" ASC;
            """).format(
                sql.Identifier("public"),
                sql.Identifier(self.table_name)
            )
            self.cursor.execute(
                query,
                (self.race_id,)
            )
            results = self.cursor.fetchall()
            return results
        except:
            logger.error(f"""{datetime.now().isoformat()}|ERROR|Error in analysis.py in function get_chronological_progress. Official error: {traceback.format_exc().replace('\n', ' ')}""")
    
    def get_candidates_vote_changes(self,data:list[tuple]):
        try:
            vote_changes:dict[str,list[int]] = {}
            candidate_1_id_index = self.table_columns.index("Candidate_1_ID")
            candidate_1_vote_count_index = self.table_columns.index("Candidate_1_VoteCount")
            candidate_2_id_index = self.table_columns.index("Candidate_2_ID")
            candidate_2_vote_count_index = self.table_columns.index("Candidate_2_VoteCount")
            candidate_3_id_index = self.table_columns.index("Candidate_3_ID")
            candidate_3_vote_count_index = self.table_columns.index("Candidate_3_VoteCount")
            for row in data:
                candidate_1_id:str = row[candidate_1_id_index]
                candidate_1_vote_count:int = row[candidate_1_vote_count_index]
                candidate_2_id:str = row[candidate_2_id_index]
                candidate_2_vote_count:int = row[candidate_2_vote_count_index]
                candidate_3_id:str = row[candidate_3_id_index]
                candidate_3_vote_count:int = row[candidate_3_vote_count_index]
                
                if candidate_1_id in vote_changes.keys():
                    vote_changes[candidate_1_id].append(candidate_1_vote_count)
                else:
                    vote_changes[candidate_1_id] = [candidate_1_vote_count]
                
                if candidate_2_id in vote_changes.keys():
                    vote_changes[candidate_2_id].append(candidate_2_vote_count)
                else:
                    vote_changes[candidate_2_id] = [candidate_2_vote_count]
                
                if candidate_3_id in vote_changes.keys():
                    vote_changes[candidate_3_id].append(candidate_3_vote_count)
                else:
                    vote_changes[candidate_3_id] = [candidate_3_vote_count]
            return vote_changes
        except:
            logger.error(f"""{datetime.now().isoformat()}|ERROR|Error in analysis.py in function get_candidates_vote_changes. Official error: {traceback.format_exc().replace('\n', ' ')}""")

    def candidate_vote_negative_changes(self,candidate_vote_counts:dict[str,list[int]]):
        previous_votes:int = 0
        current_votes:int = 0
        for candidate_id,vote_counts in candidate_vote_counts.items():
            for index,vote_count in enumerate(vote_counts):
                if vote_count < previous_votes:
                    print()
                


    def open_postgresql(self):
        try:
            self.connection_params = {
                    'dbname': os.getenv("DATABASE"),
                    'user': os.getenv("SQL_USERNAME"),
                    'password': os.getenv("SQL_PASSWORD"),
                    'host': os.getenv("HOST"),
                    'port': os.getenv("PORT")
                }
            self.connection = psycopg2.connect(**self.connection_params)
            self.cursor = self.connection.cursor()
        except:
            logger.error(f"""{datetime.now().isoformat()}|ERROR|Error in analysis.py in function open_postgresql. Official error: {traceback.format_exc().replace('\n', ' ')}""")

    def rollback_postgresql(self):
        try:
            if self.connection and not self.connection.closed:
                self.connection.rollback()
        except Exception:
            logger.error(f"{datetime.now().isoformat()}|ERROR|POSTGRESQL ROLLBACK ERROR: {traceback.format_exc().replace('\n',' ')}")

    def close_postgresql(self):
        try:
            if self.cursor:
                self.cursor.close()
                del self.cursor

            if self.connection:
                self.connection.close()
                del self.connection
        except:
            logger.error(f"""{datetime.now().isoformat()}|ERROR|Error in analysis.py in function close_postgresql. Official error: {traceback.format_exc().replace('\n', ' ')}""")

pa = ProgressAnalysis("20261103CA6482")
data = pa.get_chronological_progress()
vote_changes = pa.get_candidates_vote_changes(data=data)
print()
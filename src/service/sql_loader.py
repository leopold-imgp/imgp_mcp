from enum import Enum
from string import Template
import pandas as pd
from src import env_vars


QUERIES_FOLDER = env_vars.EVESTMENT_FOLDER / "queries"


def execute_query(sql_query: str, engine):
    df = pd.read_sql_query(sql_query, engine)
    return f"SQL query: {sql_query} \ndf: {df.to_markdown()}"


def execute_query_safe(sql_query: str, engine):
    try:
        df = pd.read_sql_query(sql_query, engine)
        return f"SQL query: {sql_query} \ndf: {df.to_markdown()}"
    except Exception as e:
        error_message = f"x SQL query failed: {e}"
        return f"SQL query: {sql_query} \n{error_message}"


def load_query(filename: str) -> Template:
    """Load a .sql file as a reusable Template."""
    path = QUERIES_FOLDER / filename

    if path.is_file():
        return Template(path.read_text())

    raise FileNotFoundError(f"File not found: {path}")

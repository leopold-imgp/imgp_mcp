import os

from src import env_vars

TABLE_DESCRIPTION_FOLDER = env_vars.EVESTMENT_FOLDER / "table_description/curated"


def list_documents() -> str:
    """Returns a list of all available table description documents."""
    return os.listdir(TABLE_DESCRIPTION_FOLDER)


def get_document_content(filename: str) -> str:
    """Retrieves the full text content of a specific file."""
    with open(os.path.join(TABLE_DESCRIPTION_FOLDER, filename), "r") as f:
        return f.read()

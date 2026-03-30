import os
from pathlib import Path

BASE_PATH = Path() / "docs/evestment/table_description/curated"


def list_documents() -> str:
    """Returns a list of all available table description documents."""
    return f"List of files with table descriptions: {os.listdir(BASE_PATH)}"


def get_document_content(filename: str) -> str:
    """Retrieves the full text content of a specific file."""
    with open(os.path.join(BASE_PATH, filename), "r") as f:
        return f.read()

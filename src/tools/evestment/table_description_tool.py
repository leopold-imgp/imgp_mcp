import os
from mcp.server.fastmcp import FastMCP

BASE_PATH = "/docs/evestment/tables_description"

evestment_docs = FastMCP("EvestmentDocs")


def list_documents() -> str:
    """Returns a list of all available table description documents."""
    return "\n".join(os.listdir(BASE_PATH))


def get_document_content(filename: str) -> str:
    """Retrieves the full text content of a specific file."""
    with open(os.path.join(BASE_PATH, filename), "r") as f:
        return f.read()

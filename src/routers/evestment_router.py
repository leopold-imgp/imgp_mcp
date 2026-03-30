from fastapi import APIRouter
from src.tools.evestment import table_description_tool


router = APIRouter(prefix="/evestment", tags=["evestment"])


@router.get("/tables_description")
def list_documents() -> str:
    """Returns a list of all available table description documents."""
    file_names = table_description_tool.list_documents()
    return f"List of files with table descriptions: {file_names}"


@router.get("/tables_description/{table_name}")
def get_document_content(table_name: str) -> str:
    """Retrieves a detailed descriptions about the provided table."""
    available_files = table_description_tool.list_documents()
    error_message = f"Unknown table: {table_name}, available tables: {available_files}"
    assert table_name in available_files, error_message
    return table_description_tool.get_document_content(table_name)

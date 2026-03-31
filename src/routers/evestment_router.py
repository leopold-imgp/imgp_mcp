from fastapi import APIRouter
from docs.evestment.querier import execute_query
from src.service.sql_loader import QueryFileEnum, load_query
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


@router.get("/analyze_firm?firm_id={firm_id}&firm_guid={firm_guid}")
def analyze_firm(firm_id: str = None, firm_guid: str = None) -> str:
    if not firm_id and not firm_guid:
        raise ValueError("Either firm_id or firm_guid must be provided.")
    execute_query()

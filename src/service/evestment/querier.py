import os
from sqlalchemy import create_engine

url = os.environ["EVESTMENT_URL"]
engine = create_engine(url)


def validate_firm(firm_identifier: str):
    request = f""" 
    SELECT firmlegal, firmid, firmguid
    FROM dbevestmentdev.public.firm
    WHERE
        (firmid = {firm_identifier} OR firmguid = {firm_identifier})
        AND firmstatus = 'Active'
    LIMIT 1;
    """

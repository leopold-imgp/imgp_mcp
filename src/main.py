from mcp.server import FastMCP
from src.tools.evestment.table_description_tool import evestment_docs

main = FastMCP("MainApp")
main.mount(evestment_docs)

if __name__ == "__main__":
    main.run()

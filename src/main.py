from fastmcp import FastMCP
from src.mcps import evestment
from starlette.middleware import Middleware
from starlette.middleware.cors import CORSMiddleware


mcp = FastMCP("MainApp")
mcp.mount(evestment.mcp)

middleware = [
    Middleware(
        CORSMiddleware,
        allow_origins=["*"],
        allow_methods=["*"],
        allow_headers=["*"],
    )
]

# Create ASGI app with middleware
http_app = mcp.http_app(middleware=middleware)


if __name__ == "__main__":
    mcp.run(transport="http", host="127.0.0.1", port=8000)

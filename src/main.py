from fastapi import FastAPI
from fastmcp import FastMCP
from src.mcps import evestment
from starlette.middleware import Middleware
from starlette.middleware.cors import CORSMiddleware

from src.routers import evestment_router

middleware = [
    Middleware(
        CORSMiddleware,
        allow_origins=["*"],
        allow_methods=["*"],
        allow_headers=["*"],
    )
]


# mcp = FastMCP("MainApp", middleware=middleware)
# mcp.mount(evestment.mcp)
# Create ASGI app with middleware
# http_app = mcp.http_app()


routes = [evestment_router.router]
fast_api_app = FastAPI(middleware=middleware)
fast_api_app.include_router(evestment_router.router)
# fast_api_app.mount("/mcp", http_app)

# if __name__ == "__main__":
#     mcp.run(transport="http", host="127.0.0.1", port=8000)

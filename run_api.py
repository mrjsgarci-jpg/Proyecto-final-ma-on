#!/usr/bin/env python3
"""Script para iniciar la API REST."""

import uvicorn

from api.config import get_settings

if __name__ == "__main__":
    settings = get_settings()
    uvicorn.run(
        "api.main:app",
        host=settings.api_host,
        port=settings.api_port,
        reload=True,
    )

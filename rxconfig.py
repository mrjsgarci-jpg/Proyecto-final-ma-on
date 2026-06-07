import os

import reflex as rx

config = rx.Config(
    app_name="plataforma_turistica",
    api_url=os.getenv("REFLEX_API_URL", "http://localhost:8000"),
)

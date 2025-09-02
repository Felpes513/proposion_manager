from fastapi import FastAPI
from app.adapters.web.auth_controller import router as auth_router
from app.adapters.web.perm_controller import router as perm_router

app = FastAPI(title="Proposion Manager - Auth")
app.include_router(auth_router)
app.include_router(perm_router)

@app.get("/health")
def health():
    return {"status": "ok"}

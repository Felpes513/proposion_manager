from fastapi import APIRouter, Depends, HTTPException, status
from typing import Callable, List, Set
from sqlalchemy.ext.asyncio import AsyncSession
from app.dependencies.db import get_session
from app.adapters.repositories.user_repository import UserRepository
from app.core.security import get_current_user_id

router = APIRouter(prefix="/perm", tags=["permissoes"])

async def _fetch_user_roles(user_id: str, session: AsyncSession) -> Set[str]:
    repo = UserRepository(session)
    roles = await repo.get_roles(user_id)
    return {r.upper() for r in roles}

def require_roles(allowed: List[str]) -> Callable:
    allowed_set = {r.upper() for r in allowed}

    async def _checker(
        user_id: str = Depends(get_current_user_id),
        session: AsyncSession = Depends(get_session),
    ) -> str:
        user_roles = await _fetch_user_roles(user_id, session)
        if user_roles & allowed_set:
            return user_id
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail=f"Permissão necessária: {', '.join(allowed_set)}",
        )
    return _checker

@router.get("/my-roles")
async def my_roles(
    user_id: str = Depends(get_current_user_id),
    session: AsyncSession = Depends(get_session),
):
    roles = await _fetch_user_roles(user_id, session)
    return {"user_id": user_id, "roles": sorted(list(roles))}

@router.get("/admin")
async def only_admin(_: str = Depends(require_roles(["ADMINISTRADOR"]))):
    return {"ok": True, "required": "ADMINISTRADOR"}

@router.get("/gerente")
async def only_gerente(_: str = Depends(require_roles(["GERENTE"]))):
    return {"ok": True, "required": "GERENTE"}

@router.get("/analista")
async def only_analista(_: str = Depends(require_roles(["ANALISTA"]))):
    return {"ok": True, "required": "ANALISTA"}

@router.get("/consultor")
async def only_consultor(_: str = Depends(require_roles(["CONSULTOR"]))):
    return {"ok": True, "required": "CONSULTOR"}

@router.get("/assistente")
async def only_assistente(_: str = Depends(require_roles(["ASSISTENTE"]))):
    return {"ok": True, "required": "ASSISTENTE"}

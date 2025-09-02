from fastapi import APIRouter, Depends, HTTPException
from fastapi.security import OAuth2PasswordRequestForm
from sqlalchemy.ext.asyncio import AsyncSession
from app.dependencies.db import get_session
from app.adapters.repositories.user_repository import UserRepository
from app.core.models.auth import RegisterIn, RegisterOut, TokenPair
from app.core.security import hash_password, verify_password, create_access_token, create_refresh_token

router = APIRouter(prefix="/auth", tags=["auth"])

@router.post("/register", response_model=RegisterOut, status_code=201)
async def register(payload: RegisterIn, session: AsyncSession = Depends(get_session)):
    repo = UserRepository(session)
    if await repo.get_by_email(payload.email):
        raise HTTPException(status_code=409, detail="E-mail já cadastrado.")
    user = await repo.create(
        nome=payload.nome, email=payload.email,
        senha_hash=hash_password(payload.senha),
        telefone=payload.telefone
    )
    return user

@router.post("/login", response_model=TokenPair)
async def login(form: OAuth2PasswordRequestForm = Depends(),
                session: AsyncSession = Depends(get_session)):
    repo = UserRepository(session)
    user = await repo.get_by_email(form.username)
    if not user:
        raise HTTPException(status_code=401, detail="Usuário não encontrado.")
    if not verify_password(form.password, user.senha_user):
        raise HTTPException(status_code=401, detail="Senha inválida.")

    user_id = str(user.id_user)

    try:
        await repo.touch_last_login(user_id)
    except Exception:
        pass

    return TokenPair(
        access_token=create_access_token(user_id),
        refresh_token=create_refresh_token(user_id)
    )

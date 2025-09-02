from pydantic import BaseModel, EmailStr, Field

class RegisterIn(BaseModel):
    nome: str = Field(min_length=3)
    email: EmailStr
    senha: str = Field(min_length=6)
    telefone: str | None = None

class RegisterOut(BaseModel):
    id_user: str
    email: EmailStr
    nome: str

class TokenPair(BaseModel):
    access_token: str
    refresh_token: str
    token_type: str = "bearer"

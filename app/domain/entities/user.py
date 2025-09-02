from sqlalchemy.orm import Mapped, mapped_column
from sqlalchemy import String, Enum, TIMESTAMP, Text
from app.dependencies.db import Base
import enum

class StatusUserEnum(str, enum.Enum):
    ATIVO = "ATIVO"
    INATIVO = "INATIVO"
    BLOQUEADO = "BLOQUEADO"

class User(Base):
    __tablename__ = "user_usuario"

    id_user: Mapped[str] = mapped_column(String(36), primary_key=True)
    telefone_user: Mapped[str | None] = mapped_column(String(20))
    nome_user: Mapped[str] = mapped_column(String(120))
    email_user: Mapped[str] = mapped_column(String(160), unique=True, index=True)
    senha_user: Mapped[str] = mapped_column(String(255))  # hash
    status_user: Mapped[StatusUserEnum] = mapped_column(Enum(StatusUserEnum), default=StatusUserEnum.ATIVO)

    date_cadastro: Mapped[None] = mapped_column(TIMESTAMP(timezone=True), nullable=True)
    date_status: Mapped[None] = mapped_column(TIMESTAMP(timezone=True), nullable=True)
    date_atualizacao: Mapped[None] = mapped_column(TIMESTAMP(timezone=True), nullable=True)
    date_ult_login: Mapped[None] = mapped_column(TIMESTAMP(timezone=True), nullable=True)
    url_avatar_user: Mapped[str | None] = mapped_column(Text)
    criado_por: Mapped[str | None] = mapped_column(String(120))
    data_criacao: Mapped[None] = mapped_column(TIMESTAMP(timezone=True), nullable=True)
    ip_atualizacao: Mapped[str | None] = mapped_column(String(50))
    atualizado_por: Mapped[str | None] = mapped_column(String(120))

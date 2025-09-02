from sqlalchemy import select, text
from sqlalchemy.ext.asyncio import AsyncSession
from app.domain.entities.user import User, StatusUserEnum
from typing import List


class UserRepository:
    def __init__(self, session: AsyncSession):
        self.session = session

    async def get_by_email(self, email: str) -> User | None:
        q = select(User).where(User.email_user == email.lower())
        res = await self.session.execute(q)
        return res.scalar_one_or_none()

    async def create(self, *, nome: str, email: str, senha_hash: str, telefone: str | None):
        stmt = text("""
            INSERT INTO user_usuario (nome_user, email_user, senha_user, telefone_user, status_user)
            VALUES (:nome, :email, :senha, :tel, :status)
            RETURNING id_user::text AS id_user, nome_user, email_user   -- 👈 cast para texto
        """)
        res = await self.session.execute(stmt, {
            "nome": nome,
            "email": email.lower(),
            "senha": senha_hash,
            "tel": telefone,
            "status": StatusUserEnum.ATIVO.value
        })
        row = res.first()
        await self.session.commit()
        return {"id_user": row.id_user, "nome": row.nome_user, "email": row.email_user}


    async def touch_last_login(self, id_user: str):
        await self.session.execute(
            text("UPDATE user_usuario SET date_ult_login = now() WHERE id_user = :id"),
            {"id": id_user}
        )
        await self.session.commit()

    async def get_roles(self, user_id: str) -> List[str]:
        stmt = text("""
            SELECT p.desc_perfil
            FROM perfil_user pu
            JOIN perfil p ON p.id_perfil = pu.id_perfil
            WHERE pu.id_user = :uid
        """)
        res = await self.session.execute(stmt, {"uid": user_id})
        return [row.desc_perfil for row in res.fetchall()]

# Proposion Manager

Sistema em **FastAPI + PostgreSQL** com autenticação JWT e controle de permissões baseado em perfis de usuário.

## 🚀 Tecnologias
- Python 3.13
- FastAPI
- SQLAlchemy (Async + asyncpg)
- Pydantic Settings
- JWT (PyJWT)
- Passlib (bcrypt)
- PostgreSQL

## 📂 Estrutura

proposion_manager/  
│── app/  
│ ├── adapters/  
│ │ ├── repositories/  
│ │ │ └── user_repository.py # Acesso ao banco  
│ │ └── web/  
│ │ ├── auth_controller.py # Registro/Login  
│ │ └── perm_controller.py # Rotas por permissão  
│ ├── configs/  
│ │ └── settings.py # Configurações via .env  
│ ├── core/  
│ │ └── security.py # JWT + segurança  
│ ├── dependencies/  
│ │ └── db.py # Conexão com PostgreSQL  
│ ├── domain/  
│ │ └── entities/user.py # Modelo User  
│ └── main.py # Ponto de entrada FastAPI  
│── .env # Configurações do ambiente  
│── requirements.txt  

## ⚙️ Configuração

### 1. Clone o repositório
```bash
git clone https://github.com/seu-usuario/proposion_manager.git
cd proposion_manager

### 2. Crie o ambiente virtual
python -m venv venv
source venv/Scripts/activate  # Windows PowerShell: venv\Scripts\activate

### 3. Instale as dependências
pip install -r requirements.txt

### 4. Banco de Dados
CREATE DATABASE proposion_manager;
CREATE USER app_user WITH PASSWORD 'sua_senha';
GRANT ALL PRIVILEGES ON DATABASE proposion_manager TO app_user;

### 5. Configure o arquivo .env
DATABASE_URL=postgresql+asyncpg://app_user:sua_senha@127.0.0.1:5432/proposion_manager
JWT_SECRET=troque-por-um-segredo-grande-aqui
JWT_ALG=HS256
JWT_ACCESS_EXPIRES_MIN=60
JWT_REFRESH_EXPIRES_DAYS=7

### 6. Rode o servidor
uvicorn app.main:app --reload

http://127.0.0.1:8000/docs

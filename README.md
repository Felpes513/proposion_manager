# Proposal Manager

> Projeto de estudo para aprender Python e desenvolver uma API de autenticacao com controle de usuarios, JWT e permissoes por perfil.

---

## O que e o Proposal Manager?

O **Proposal Manager** e um projeto backend criado para estudar o desenvolvimento de APIs com Python.

A proposta principal e construir uma base de autenticacao e autorizacao, simulando um sistema com cadastro de usuarios, login, geracao de tokens JWT e controle de acesso baseado em perfis.

---

## Como funciona?

1. **A API expoe endpoints com FastAPI**, separando rotas de autenticacao, permissoes e health check.

2. **O cadastro de usuarios cria registros no PostgreSQL**, mantendo dados como nome, email, telefone, senha criptografada e status do usuario.

3. **O login valida credenciais e retorna tokens JWT**, permitindo autenticar chamadas protegidas usando Bearer Token.

4. **As senhas sao protegidas com hash usando bcrypt**, evitando armazenar senhas em texto puro.

5. **O controle de acesso e baseado em perfis**, permitindo restringir endpoints para usuarios com papeis especificos como administrador, gerente, analista, consultor e assistente.

6. **A configuracao e carregada por variaveis de ambiente**, deixando credenciais, segredo JWT e expiracao dos tokens fora do codigo.

---

## Funcionalidades

- Cadastro de usuarios
- Login com OAuth2 Password Flow
- Geracao de access token e refresh token com JWT
- Criptografia de senhas com bcrypt
- Consulta dos perfis do usuario autenticado
- Rotas protegidas por perfil de usuario
- Health check da aplicacao
- Persistencia assincrona com PostgreSQL
- Configuracao via arquivo `.env`
- Documentacao interativa automatica pelo FastAPI

---

## Stack

| Camada | Tecnologia |
|---|---|
| Linguagem | Python 3.13 |
| Framework | FastAPI |
| Servidor ASGI | Uvicorn |
| Banco de dados | PostgreSQL |
| ORM | SQLAlchemy Async |
| Driver PostgreSQL | asyncpg |
| Validacao / Configuracao | Pydantic / Pydantic Settings |
| Autenticacao | JWT / OAuth2 |
| Seguranca de senha | Passlib / bcrypt |

---

## Estrutura do projeto

```text
proposal-manager/
  app/
    adapters/
      repositories/
        user_repository.py
      web/
        auth_controller.py
        perm_controller.py
    configs/
      settings.py
    core/
      models/
        auth.py
      security.py
    dependencies/
      db.py
    domain/
      entities/
        user.py
    main.py
  init-db/
    schema.sql
  .env
  requirements.txt
```

Principais convencoes:

- `adapters/web`: controllers e rotas HTTP da API
- `adapters/repositories`: acesso ao banco de dados
- `configs`: configuracoes carregadas por variaveis de ambiente
- `core`: regras centrais de autenticacao, seguranca e modelos auxiliares
- `dependencies`: dependencias compartilhadas, como sessao do banco
- `domain/entities`: entidades persistidas no banco
- `init-db`: scripts SQL para preparar a estrutura do PostgreSQL

---

## Endpoints principais

| Metodo | Rota | Descricao |
|---|---|---|
| `GET` | `/health` | Verifica se a API esta respondendo |
| `POST` | `/auth/register` | Cadastra um novo usuario |
| `POST` | `/auth/login` | Autentica o usuario e retorna tokens JWT |
| `GET` | `/perm/my-roles` | Lista os perfis do usuario autenticado |
| `GET` | `/perm/admin` | Rota protegida para administradores |
| `GET` | `/perm/gerente` | Rota protegida para gerentes |
| `GET` | `/perm/analista` | Rota protegida para analistas |
| `GET` | `/perm/consultor` | Rota protegida para consultores |
| `GET` | `/perm/assistente` | Rota protegida para assistentes |

---

## Por que foi desenvolvido?

Este projeto foi criado para aprender Python aplicado ao desenvolvimento backend.

Os principais objetivos sao praticar:

- Como criar uma API com FastAPI
- Como organizar um projeto backend em camadas
- Como conectar uma aplicacao Python ao PostgreSQL
- Como implementar cadastro e login de usuarios
- Como gerar e validar tokens JWT
- Como proteger senhas usando hash
- Como controlar acesso por perfis e permissoes
- Como estruturar configuracoes usando variaveis de ambiente

---

## Proximos passos

Algumas evolucoes possiveis:

- [ ] Corrigir e padronizar o nome do projeto entre `Proposal Manager` e `Proposion Manager`
- [ ] Adicionar migrations com Alembic
- [ ] Criar testes automatizados para autenticacao e permissoes
- [ ] Implementar renovacao de access token usando refresh token
- [ ] Adicionar logout e invalidacao de tokens
- [ ] Criar endpoint para gerenciamento de usuarios
- [ ] Criar endpoint para gerenciamento de perfis e permissoes
- [ ] Adicionar Docker Compose para PostgreSQL e API
- [ ] Documentar exemplos de requests e responses
- [ ] Separar configuracoes por ambiente

---

## Rodando o projeto

### Criando ambiente virtual

```bash
python -m venv venv
```

No Windows PowerShell:

```bash
.\venv\Scripts\Activate.ps1
```

No Linux/macOS:

```bash
source venv/bin/activate
```

### Instalando dependencias

```bash
pip install -r requirements.txt
```

### Configurando o banco de dados

Crie um banco PostgreSQL e execute o script de schema:

```bash
psql -U postgres -d proposal_manager -f init-db/schema.sql
```

Se preferir criar o banco manualmente:

```sql
CREATE DATABASE proposal_manager;
```

Depois execute o conteudo de `init-db/schema.sql` no banco criado.

### Configurando variaveis de ambiente

Crie ou ajuste o arquivo `.env` na raiz do projeto:

```env
DATABASE_URL=postgresql+asyncpg://usuario:senha@127.0.0.1:5432/proposal_manager
JWT_SECRET=troque-por-um-segredo-grande-aqui
JWT_ALG=HS256
JWT_ACCESS_EXPIRES_MIN=60
JWT_REFRESH_EXPIRES_DAYS=7
```

### Executando a API

```bash
uvicorn app.main:app --reload
```

A API fica disponivel em:

```text
http://127.0.0.1:8000
```

A documentacao interativa fica disponivel em:

```text
http://127.0.0.1:8000/docs
```

---

## Scripts e comandos uteis

| Comando | Descricao |
|---|---|
| `uvicorn app.main:app --reload` | Inicia a API em modo desenvolvimento |
| `pip install -r requirements.txt` | Instala as dependencias do projeto |
| `psql -U postgres -d proposal_manager -f init-db/schema.sql` | Executa o schema inicial do banco |

---

## Variaveis de ambiente

| Variavel | Descricao |
|---|---|
| `DATABASE_URL` | URL de conexao assincrona com PostgreSQL |
| `JWT_SECRET` | Chave secreta usada para assinar os tokens JWT |
| `JWT_ALG` | Algoritmo usado na assinatura do JWT |
| `JWT_ACCESS_EXPIRES_MIN` | Tempo de expiracao do access token em minutos |
| `JWT_REFRESH_EXPIRES_DAYS` | Tempo de expiracao do refresh token em dias |

---

## Aprendizados trabalhados

- Fundamentos de Python para backend
- Criacao de APIs REST com FastAPI
- Autenticacao com JWT
- Controle de usuarios e perfis
- Hash de senhas com bcrypt
- Persistencia com SQLAlchemy Async
- Uso de PostgreSQL em uma API
- Separacao de responsabilidades por camadas
- Configuracao de ambiente com `.env`

---

<p align="center">Desenvolvido por <strong>Felipe Souza Moreira</strong></p>

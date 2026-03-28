# FastAPI Project

## Stack
- FastAPI + Python 3.12+ + Pydantic v2
- SQLAlchemy 2.0 + Alembic for migrations
- PostgreSQL (asyncpg)
- Redis for caching/sessions
- pytest + httpx for testing
- uv for package management
- Docker for containerization

## Project Structure
```
src/
├── app/
│   ├── main.py               # FastAPI app instance, middleware, startup
│   ├── config.py              # Settings (pydantic-settings)
│   ├── dependencies.py        # Shared dependencies (get_db, get_current_user)
│   ├── api/
│   │   ├── v1/
│   │   │   ├── router.py      # API v1 router (includes all sub-routers)
│   │   │   ├── users.py       # User endpoints
│   │   │   └── posts.py       # Post endpoints
│   ├── models/                # SQLAlchemy models
│   │   ├── user.py
│   │   └── post.py
│   ├── schemas/               # Pydantic schemas (request/response)
│   │   ├── user.py
│   │   └── post.py
│   ├── services/              # Business logic
│   │   ├── user_service.py
│   │   └── post_service.py
│   ├── core/                  # Auth, security, exceptions
│   │   ├── auth.py
│   │   ├── security.py
│   │   └── exceptions.py
│   └── db/
│       ├── session.py         # Database session factory
│       └── migrations/        # Alembic migrations
tests/
├── conftest.py                # Shared fixtures
├── test_users.py
└── test_posts.py
pyproject.toml                 # Project config (uv)
Dockerfile
docker-compose.yml
```

## Commands
- `uv run fastapi dev` — Dev server with hot reload
- `uv run fastapi run` — Production server
- `uv run pytest` — Run tests
- `uv run alembic upgrade head` — Run migrations
- `uv run alembic revision --autogenerate -m "msg"` — Create migration
- `uv run ruff check .` — Lint
- `uv run ruff format .` — Format
- `uv run mypy .` — Type check

## Key Conventions
- Pydantic v2 models for ALL request/response schemas (never raw dicts)
- Dependency injection via `Depends()` for DB sessions, auth, services
- Async everywhere: async def endpoints, asyncpg, async SQLAlchemy
- Custom exception handlers for consistent error responses
- API versioning via router prefixes: `/api/v1/`
- Background tasks via `BackgroundTasks` or Celery/ARQ for heavy work
- Structured logging with `structlog`

## Anti-Patterns
- Sync database calls in async endpoints (blocks event loop)
- Business logic in route handlers (put in services)
- Raw SQL without parameterized queries
- Missing Pydantic schemas (returning raw ORM objects)
- Not using Depends() for shared dependencies
- Catching bare `Exception` instead of specific types

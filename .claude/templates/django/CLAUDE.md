# Django Project

## Stack
- Django 5+ + Python 3.12+
- Django REST Framework (DRF) for APIs
- PostgreSQL + Django ORM
- Celery + Redis for background tasks
- pytest-django for testing
- uv for package management
- Docker for containerization

## Project Structure
```
src/
├── config/                   # Project configuration
│   ├── settings/
│   │   ├── base.py           # Shared settings
│   │   ├── local.py          # Development overrides
│   │   └── production.py     # Production overrides
│   ├── urls.py               # Root URL configuration
│   ├── wsgi.py
│   └── asgi.py
├── apps/
│   ├── users/                # Users app
│   │   ├── models.py
│   │   ├── views.py          # DRF ViewSets
│   │   ├── serializers.py    # DRF Serializers
│   │   ├── urls.py
│   │   ├── admin.py
│   │   ├── services.py       # Business logic
│   │   └── tests/
│   └── posts/                # Posts app
│       ├── models.py
│       ├── views.py
│       └── ...
├── common/                   # Shared utilities
│   ├── models.py             # Base model (timestamps, soft delete)
│   ├── permissions.py
│   └── pagination.py
manage.py
pyproject.toml
Dockerfile
docker-compose.yml
```

## Commands
- `uv run python manage.py runserver` — Dev server
- `uv run python manage.py migrate` — Run migrations
- `uv run python manage.py makemigrations` — Create migrations
- `uv run python manage.py createsuperuser` — Create admin user
- `uv run pytest` — Run tests
- `uv run ruff check .` — Lint
- `uv run celery -A config worker -l info` — Start Celery worker

## Key Conventions
- Apps are self-contained: models, views, serializers, tests, URLs
- Business logic in `services.py` (not in views or serializers)
- DRF ViewSets + Routers for REST APIs
- DRF Serializers for validation and response shaping
- Split settings by environment (base/local/production)
- Custom User model from day one (extend AbstractUser)
- Base model with created_at, updated_at, soft delete
- Use `select_related()` and `prefetch_related()` to prevent N+1

## Anti-Patterns
- Business logic in views or serializers (use services)
- Not using select_related/prefetch_related (N+1 queries)
- Using the default User model (always extend AbstractUser)
- Monolithic settings.py (split by environment)
- Fat models (put business logic in services, not models)

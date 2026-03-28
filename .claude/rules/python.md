---
paths:
  - "**/*.py"
  - "pyproject.toml"
  - "setup.py"
  - "requirements*.txt"
---

# Python Rules

- Follow PEP 8 (enforced by ruff)
- Type hints on ALL function signatures
- Google-style docstrings for all public functions/classes
- Use f-strings for string formatting
- Max line length: 100 characters
- Use pyproject.toml (not setup.py) for project config
- Use uv or pip for dependency management — virtual envs required
- Use ruff for linting and formatting
- Use dataclasses or Pydantic models for structured data
- Use enums for fixed sets of values
- Context managers for resource management (with statement)
- pathlib.Path instead of os.path
- logging module (not print) for app output
- Catch specific exceptions — never bare except
- pytest with fixtures for testing
- @pytest.mark.parametrize for data-driven tests

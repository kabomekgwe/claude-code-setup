# Go Fiber Project

## Stack
- Go 1.22+ + Fiber v2 (Express-like)
- GORM or sqlc for database
- PostgreSQL
- Air for hot reload
- testify for testing

## Project Structure
```
cmd/
└── server/
    └── main.go               # Entry point
internal/
├── config/                   # Configuration loading
│   └── config.go
├── handlers/                 # HTTP handlers (controllers)
│   ├── user_handler.go
│   └── post_handler.go
├── middleware/                # Fiber middleware
│   ├── auth.go
│   └── logger.go
├── models/                   # Database models
│   ├── user.go
│   └── post.go
├── services/                 # Business logic
│   ├── user_service.go
│   └── post_service.go
├── repository/               # Database access layer
│   ├── user_repo.go
│   └── post_repo.go
├── routes/                   # Route definitions
│   └── routes.go
└── types/                    # Request/response types
    └── user_types.go
pkg/                          # Shared/public packages
migrations/                   # SQL migrations
go.mod
go.sum
Makefile
Dockerfile
```

## Commands
- `make dev` or `air` — Dev server with hot reload
- `make build` — Build binary
- `make test` — Run tests
- `make lint` — Run golangci-lint
- `make migrate-up` — Run migrations
- `make migrate-down` — Rollback migrations

## Key Conventions
- Clean Architecture: handlers → services → repository
- Accept interfaces, return structs
- Error wrapping: `fmt.Errorf("creating user: %w", err)`
- Table-driven tests with `t.Run()`
- Context propagation for cancellation and timeouts
- Structured logging with slog
- Graceful shutdown handling

## Anti-Patterns
- Ignoring errors with `_`
- Global mutable state
- Not using context.Context for cancellation
- Business logic in handlers (use services)
- Raw SQL without parameterized queries

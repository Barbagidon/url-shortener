include .env
export

PROJECT_ROOT := $(shell pwd)
export PROJECT_ROOT

MIGRATE_DB_URL := postgres://${POSTGRES_USER}:${POSTGRES_PASSWORD}@shortener-postgres:5432/${POSTGRES_DB}?sslmode=disable
MIGRATE_CMD := docker compose run --rm shortener-postgres-migrate -path=/migrations -database "$(MIGRATE_DB_URL)"

.PHONY: postgres-up postgres-forward-up compose-down migrate-up migrate-down app-run

postgres-forward-up:
	docker compose up -d shortener-postgres port-forwarder

compose-down:
	docker compose down

migrate-up:
	$(MIGRATE_CMD) up

migrate-down:
	$(MIGRATE_CMD) down $(or $(steps),1)

app-run:
	go run ./cmd/shortener/main.go
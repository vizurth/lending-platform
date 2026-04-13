COMPOSE_FILE  := docker-compose.yml

.PHONY: up down test test-integration lint mock

up:
	docker-compose -f $(COMPOSE_FILE) up -d --build

down:
	docker-compose -f $(COMPOSE_FILE) down -v

test:
	go test -race ./...

test-integration:
	go test -race -tags=integration -timeout=60s ./...

lint:
	golangci-lint run ./...

mock:
	mockery
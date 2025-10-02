# Makefile for Laravel + Docker (from assistant output)
DOCKER_COMPOSE ?= docker-compose
COMPOSE_FILE ?= -f docker-compose.yml
PROD_COMPOSE_FILE ?= -f docker-compose.prod.yml
APP_SERVICE ?= app
DB_SERVICE ?= db
NODE_SERVICE ?= node
COMPOSER_SERVICE ?= composer

BACKUP_DIR ?= ./backups
NOW := $(shell date +%Y%m%d_%H%M%S)

.PHONY: help up build start stop down restart logs shell exec composer-install composer-update                 artisan migrate migrate-fresh migrate-rollback migrate-seed key storage-link cache-optimize                 npm-install npm-dev npm-build test db-backup db-restore prune clean production-up production-deploy

help:
	@echo "Makefile targets: up, build, start, stop, down, restart, logs, shell, exec, composer-install, composer-update, artisan, migrate, migrate-fresh, storage-link, npm-install, npm-dev, npm-build, test, db-backup, db-restore, prune, clean, production-up, production-deploy"

up:
	@echo "=> Building and starting containers..."
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) up -d --build

build:
	@echo "=> Building images..."
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) build --no-cache

start:
	@echo "=> Starting containers..."
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) up -d

stop:
	@echo "=> Stopping containers..."
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) stop

down:
	@echo "=> Stopping and removing containers (preserve volumes)..."
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) down

restart: down up

logs:
	@SERVICE=$(or ${SERVICE},$(APP_SERVICE));         	echo "=> Attaching logs for $$SERVICE...";         	$(DOCKER_COMPOSE) $(COMPOSE_FILE) logs -f $$SERVICE

shell:
	@echo "=> Opening shell in $(APP_SERVICE)..."
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec $(APP_SERVICE) bash

exec:
	@test -n "$(CMD)" || (echo "Usage: make exec CMD=\"command\""; exit 1)
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec $(APP_SERVICE) sh -lc "$(CMD)"

composer-install:
	@echo "=> composer install (через сервис composer или app)"
	@if $(DOCKER_COMPOSE) $(COMPOSE_FILE) ps -q $(COMPOSER_SERVICE) > /dev/null 2>&1; then         		$(DOCKER_COMPOSE) $(COMPOSE_FILE) run --rm $(COMPOSER_SERVICE) install --prefer-dist --no-interaction;         	else         		$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec $(APP_SERVICE) composer install --no-interaction --prefer-dist;         	fi

composer-update:
	@if $(DOCKER_COMPOSE) $(COMPOSE_FILE) ps -q $(COMPOSER_SERVICE) > /dev/null 2>&1; then         		$(DOCKER_COMPOSE) $(COMPOSE_FILE) run --rm $(COMPOSER_SERVICE) update;         	else         		$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec $(APP_SERVICE) composer update;         	fi

artisan:
	@test -n "$(ARGS)" || (echo "Usage: make artisan ARGS=\"migrate --force\""; exit 1)
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec $(APP_SERVICE) php artisan $(ARGS)

migrate:
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec $(APP_SERVICE) php artisan migrate --force

migrate-fresh:
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec $(APP_SERVICE) php artisan migrate:fresh --seed --force

migrate-rollback:
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec $(APP_SERVICE) php artisan migrate:rollback

migrate-seed:
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec $(APP_SERVICE) php artisan db:seed

key:
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec $(APP_SERVICE) php artisan key:generate

storage-link:
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec $(APP_SERVICE) php artisan storage:link

cache-optimize:
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec $(APP_SERVICE) php artisan optimize

npm-install:
	@echo "=> npm install (в контейнере node)"
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) run --rm $(NODE_SERVICE) sh -lc "npm ci"

npm-dev:
	@echo "=> npm run dev (в контейнере node)"
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) run --rm $(NODE_SERVICE) sh -lc "npm run dev"

npm-build:
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) run --rm $(NODE_SERVICE) sh -lc "npm run build"

test:
	@echo "=> Running tests..."
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec $(APP_SERVICE) php artisan test

db-backup:
	@mkdir -p $(BACKUP_DIR)
	@echo "=> Dumping database to $(BACKUP_DIR)/db-$(NOW).sql ..."
	@DB_NAME=$$(grep -E '^DB_DATABASE=' .env | cut -d= -f2- || echo "laravel") ;         	DB_USER=$$(grep -E '^DB_USERNAME=' .env | cut -d= -f2- || echo "laravel") ;         	DB_PASS=$$(grep -E '^DB_PASSWORD=' .env | cut -d= -f2- || echo "secret") ;         	$(DOCKER_COMPOSE) $(COMPOSE_FILE) exec -T $(DB_SERVICE) sh -c "exec mysqldump -u$${DB_USER} -p'$${DB_PASS}' $${DB_NAME}" > $(BACKUP_DIR)/db-$(NOW).sql

db-restore:
	@test -n "$(FILE)" || (echo "Usage: make db-restore FILE=./backups/db-20210101.sql"; exit 1)
	@echo "=> Restoring DB from $(FILE)..."
	@DB_NAME=$$(grep -E '^DB_DATABASE=' .env | cut -d= -f2- || echo "laravel") ;         	DB_USER=$$(grep -E '^DB_USERNAME=' .env | cut -d= -f2- || echo "laravel") ;         	DB_PASS=$$(grep -E '^DB_PASSWORD=' .env | cut -d= -f2- || echo "secret") ;         	cat $(FILE) | $(DOCKER_COMPOSE) $(COMPOSE_FILE) exec -T $(DB_SERVICE) sh -c "mysql -u$${DB_USER} -p'$${DB_PASS}' $${DB_NAME}"

prune:
	@echo "=> Docker system prune -af (удалит все неиспользуемые образы/контейнеры/сети!)"
	@docker system prune -af

clean:
	@echo "=> docker-compose down -v --rmi local --remove-orphans"
	$(DOCKER_COMPOSE) $(COMPOSE_FILE) down -v --rmi local --remove-orphans

production-up:
	@echo "=> Starting production compose..."
	$(DOCKER_COMPOSE) $(PROD_COMPOSE_FILE) up -d --build

production-deploy:
	@echo "=> Example deploy sequence (adjust to your environment)"
	@echo "  1) Pull from git on server"
	@echo "  2) docker-compose -f docker-compose.prod.yml pull"
	@echo "  3) docker-compose -f docker-compose.prod.yml up -d --remove-orphans"
	@echo "  4) docker-compose -f docker-compose.prod.yml exec -T app php artisan migrate --force"

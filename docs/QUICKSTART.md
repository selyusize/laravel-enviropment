# Quickstart — краткая и надёжная инструкция для разработки

Следуйте этим шагам, чтобы быстро получить рабочее локальное окружение.

## Требования
- Установлены Docker и Docker Compose.
- Код Laravel расположен в папке `src/` репозитория.
- Имеется базовое понимание терминала (bash).

## Шаги
1. Скопируйте шаблон `.env` и настройте его:
   ```bash
   cp .env.example .env
   # редактируйте .env, при необходимости установите DB_* и APP_URL
   ```
2. Поднимите стек (development):
   ```bash
   make up
   # или
   docker-compose up -d --build
   ```
3. Установите PHP зависимости:
   ```bash
   make composer-install
   ```
4. Сгенерируйте APP_KEY и выполните миграции:
   ```bash
   make key
   make migrate
   ```
5. (Опционально) Подключите MailHog и/или Redis для удобства разработки:
   ```bash
   docker-compose -f docker-compose.yml -f docker/optional/mailhog.yml -f docker/optional/redis.yml up -d --build
   ```
6. Откройте приложение: `http://localhost:8000`. MailHog UI — `http://localhost:8025` (если включён).

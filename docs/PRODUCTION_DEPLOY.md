# Деплой в production — пошаговая инструкция

Этот документ — рабочий чеклист для развёртывания приложения в production-среде.

## Подготовка сервера
1. Подключитесь по SSH: `ssh user@server`.
2. Установите Docker и Docker Compose (если ещё нет).
3. Склонируйте репозиторий и настройте `.env` (обязательно APP_ENV=production, APP_DEBUG=false).

## Рекомендуемый процесс (CI/CD)
1. Сборка образов в CI и публикация в Registry (Docker Hub, GHCR):
   - `docker build -t registry/your-app:${GIT_SHA} -f docker/php/Dockerfile.prod .`
   - `docker push registry/your-app:${GIT_SHA}`
2. На сервере выполнить `docker-compose -f docker-compose.prod.yml pull` и `docker-compose -f docker-compose.prod.yml up -d --remove-orphans`.
3. Выполнить миграции и кеширование конфигураций:
   ```bash
   docker-compose -f docker-compose.prod.yml exec -T app php artisan migrate --force
   docker-compose -f docker-compose.prod.yml exec -T app php artisan config:cache
   docker-compose -f docker-compose.prod.yml exec -T app php artisan route:cache
   docker-compose -f docker-compose.prod.yml exec -T app php artisan view:cache
   ```
4. Настроить Supervisor/Workers и убедиться, что бэкапы БД и логов настроены.
5. Контролировать систему: мониторинг, алерты, логирование и бэкапы.

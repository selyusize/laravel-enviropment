# Справочник файлов — что за что отвечает

Краткое описание ключевых файлов и директорий. Используйте как быстрый reference при настройке и отладке.

## В корне проекта
- `docker-compose.yml` — основной compose для разработки (app, nginx, db и т.д.).
- `docker-compose.prod.yml` — compose для продакшна (production-ready; образы для prod).
- `.env.example` — шаблон переменных окружения (копируйте в `.env` и редактируйте).
- `Makefile` — набор удобных команд: поднять стек, выполнить миграции, сделать бэкап и т.д.
- `.gitignore` — подробный список игнорируемых файлов.

## docker/
- `docker/php/Dockerfile` — dev-образ PHP 8.2 (с Xdebug, настройкой пользователя для корректных прав).
- `docker/php/Dockerfile.prod` — prod-образ PHP 8.2 (с OPcache, composer install --no-dev при сборке).
- `docker/php/supervisord.conf` — конфиг Supervisor для воркеров и планировщика.
- `docker/nginx/default.conf` — конфиг Nginx для разработки.
- `docker/nginx/default.prod.conf` — Nginx конфиг для production (заголовки безопасности, кэширование статики).
- `docker/nginx/ssl.conf` — пример конфигурации для HTTPS (использует /etc/letsencrypt).
- `docker/nginx/redirect_to_https.conf` — перенаправление HTTP->HTTPS.
- `docker/mysql/my.cnf` — минимальные настройки MySQL.
- `docker/cron/scheduler.sh` — скрипт для запуска `php artisan schedule:run` в цикле.
- `docker/certbot/renew_cert.sh` — скрипт для продления сертификатов и перезагрузки nginx.
- `docker/optional/*.yml` — сниппеты compose для опциональных сервисов (mailhog, redis, certbot, cron/worker).

## docs/
- `docs/*` — все руководства и пояснения (mail, certbot, cron, redis, payments, supervisor).

## Когда менять файлы
- В Dockerfile вносят изменения при необходимости установить нативные расширения или системные утилиты.
- Nginx конфиги изменяются при добавлении специфических rewrite/headers/кеширования.
- Compose сниппеты используются для безопасного добавления сервисов без правки основного файла.

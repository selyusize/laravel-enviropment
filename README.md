# Laravel Docker Setup (Generated)

Файлы в этом архиве:
- docker/php/Dockerfile (dev)
- docker/php/Dockerfile.prod (prod)
- docker/nginx/default.conf
- docker/nginx/default.prod.conf
- docker/mysql/my.cnf
- docker-compose.yml
- docker-compose.prod.yml
- .env.example
- Makefile
- .gitignore

## Быстрый старт
1. Скопируйте .env.example в .env и отредактируйте переменные.
2. Поместите ваш Laravel-проект в папку `src/`.
3. Запустите `make up` или `docker-compose up -d --build`.
4. Выполните `make composer-install` и `make key` и `make migrate`.

## Содержимое генерировано ассистентом.

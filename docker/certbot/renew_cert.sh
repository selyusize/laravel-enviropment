#!/bin/sh
# Скрипт для обновления сертификатов и перезагрузки nginx (пример)
set -e

echo "Running certbot renew..."
certbot renew --non-interactive --quiet

echo "Reloading nginx..."
nginx -s reload

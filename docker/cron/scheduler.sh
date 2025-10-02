#!/bin/sh
# Simple wrapper to run Laravel scheduler every minute inside a container.
set -e

echo "Starting Laravel scheduler loop..."
while true; do
  php /var/www/artisan schedule:run --verbose --no-interaction
  sleep 60
done

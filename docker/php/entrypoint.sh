#!/bin/sh
set -e

if [ "$RUN_MIGRATIONS" = "true" ]; then
    php artisan migrate:fresh --seed --force
fi

chown -R www-data:www-data storage bootstrap/cache

exec "$@"
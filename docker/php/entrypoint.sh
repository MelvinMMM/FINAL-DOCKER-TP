#!/bin/sh
set -e

if [ ! -f env. ]; then
    cp .env.example .env
fi

php artisan key:generate
php artisan migrate:fresh --seed --force

chown -R www-data:www-data storage bootstrap/cache

exec "$@"
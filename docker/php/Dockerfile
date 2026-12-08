FROM php:8.2-fpm
LABEL description="php"
WORKDIR /var/www/html

COPY --from=composer:2.11.3 /usr/bin/composer /usr/bin/composer
COPY . .
# COPY --from=assets /app/public/build ./public/build 

# RUN docker-php-ext-install pdo_mysql mbstring xml bcmath zip intl
# COPY . .
# ^ TO-DO: Installer les extensions (--> voir https://hub.docker.com/_/php)

RUN composer install
ENTRYPOINT [ "entrypoint.sh" ]

# EXPOSE 80
# EXPOSE 9999
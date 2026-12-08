FROM php:8.2-fpm
LABEL description="php"
WORKDIR /var/www/html

COPY --from=composer:2.11.3 /usr/bin/composer /usr/bin/composer
COPY src/ .
COPY docker/php/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod a+x /usr/local/bin/entrypoint.sh
# RUN apt-update && apt-install -y docker-php-ext-install pdo_mysql mbstring xml bcmath zip intl
# COPY . .
# ^ TO-DO: Installer les extensions (--> voir https://hub.docker.com/_/php)
RUN composer install \
    && ([ -f .env ] || cp .env.example .env) \
    && php artisan key:generate

ENTRYPOINT [ "/usr/local/bin/entrypoint.sh" ]
CMD ["php-fpm"]

EXPOSE 80
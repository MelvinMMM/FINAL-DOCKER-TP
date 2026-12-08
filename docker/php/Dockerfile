FROM laravel_php:latest
LABEL description="php"
WORKDIR /var/www/html


COPY src/ .
COPY docker/php/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod a+x /usr/local/bin/entrypoint.sh \
    && sed -i 's/\r$//' /usr/local/bin/entrypoint.sh \
    && composer install --no-interaction --no-progress \
    && ([ -f .env ] || cp .env.example .env) \
    && php artisan key:generate

ENTRYPOINT [ "/usr/local/bin/entrypoint.sh" ]
CMD ["php-fpm"]

EXPOSE 80
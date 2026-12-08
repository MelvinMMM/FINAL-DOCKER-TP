FROM php:8.2-fpm
LABEL description="php"
WORKDIR /var/www/html

RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    unzip \
    libicu-dev \
    libzip-dev \
    libonig-dev \
    libxml2-dev \
    && docker-php-ext-install \
    pdo_mysql \
    mbstring \
    xml \
    bcmath \
    zip \
    intl \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2.11.3 /usr/bin/composer /usr/bin/composer
COPY src/conf/php-fpm/www.conf /usr/local/etc/php-fpm.d/www.conf
COPY docker/php/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN sed -i 's/\r$//' /usr/local/bin/entrypoint.sh \
    && chmod a+x /usr/local/bin/entrypoint.sh

COPY src/ .

RUN composer install \
    && ([ -f .env ] || cp .env.example .env) \
    && php artisan key:generate

ENTRYPOINT [ "/usr/local/bin/entrypoint.sh" ]
CMD ["php-fpm"]

EXPOSE 9000
# Image PHP avec PHP-FPM
FROM php:8.2-fpm

# Installation des dépendances/exten système
RUN apt-get update && apt-get install -y -no \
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

# Installation de Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Installation de Node.js 20 et npm
COPY --from=node:20-bookworm-slim /usr/local/bin/node /usr/local/bin/node
COPY --from=node:20-bookworm-slim /usr/local/lib/node_modules /usr/local/lib/node_modules

RUN ln -s /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm

# Dossier de travail Laravel
WORKDIR /var/www/html

# Intégration de la configuration PHP-FPM
COPY src/conf/php-fpm/www.conf /usr/local/etc/php-fpm/www.conf

# Port interne de PHP-FPM
EXPOSE 9000

# Démarrage de PHP-FPM
CMD ["php-fpm"]

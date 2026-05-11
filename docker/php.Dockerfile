FROM php:8.2-fpm-alpine

# Instala dependências do sistema e do PostgreSQL
RUN apk add --no-cache \
    libpq-dev \
    unzip \
    git \
    curl

# Instala extensões do PHP necessárias para o Laravel e Postgres
RUN docker-php-ext-install pdo pdo_pgsql pcntl

# Instala o Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html
# Use PHP 8.1.33 specifically
FROM php:8.1.33-cli

# Install system dependencies and PHP extensions for Laravel
RUN apt-get update && apt-get install -y \
    curl git unzip zip \
    libpng-dev libjpeg-dev libfreetype6-dev \
    libonig-dev libxml2-dev libzip-dev \
    libpq-dev pkg-config \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install \
        pdo_mysql \
        pdo_pgsql \
        mbstring \
        zip \
        xml \
        gd \
        bcmath \
        exif \
        pcntl \
        opcache \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Install Composer 2.8.10 specifically
RUN curl -sS https://getcomposer.org/installer | php -- --version=2.8.10 \
    && mv composer.phar /usr/local/bin/composer

WORKDIR /app

FROM php:8.2-fpm

ARG UID=1000
ARG GID=1000

RUN apt-get update && apt-get install -y \
    git \
    curl \
    ca-certificates \
    gnupg2 \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    zip \
    unzip \
    libzip-dev \
    libicu-dev \
    default-mysql-client \
    zip \
    nano \
    supervisor \
 && apt-get clean && rm -rf /var/lib/apt/lists/*

RUN docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd zip intl

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

RUN pecl install xdebug \
 && docker-php-ext-enable xdebug

RUN { \
    echo "xdebug.mode=develop,debug"; \
    echo "xdebug.start_with_request=no"; \
    echo "xdebug.client_host=host.docker.internal"; \
    echo "xdebug.client_port=9003"; \
} > /usr/local/etc/php/conf.d/xdebug.ini

RUN groupadd -g ${GID} www \
 && useradd -u ${UID} -ms /bin/bash -g www www

WORKDIR /var/www

RUN mkdir -p /var/www \
 && chown -R www:www /var/www

USER www

EXPOSE 9000

CMD ["php-fpm"]

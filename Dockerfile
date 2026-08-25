FROM docker.io/library/php:8-apache

LABEL org.opencontainers.image.source=https://github.com/digininja/DVWA
LABEL org.opencontainers.image.description="DVWA pre-built image."
LABEL org.opencontainers.image.licenses="gpl-3.0"

WORKDIR /var/www/html

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 CMD ["/bin/true"]

# https://www.php.net/manual/en/image.installation.php
RUN apt-get update \
 && export DEBIAN_FRONTEND=noninteractive \
 && apt-get install -y --no-install-recommends zlib1g-dev libpng-dev libjpeg-dev libfreetype6-dev iputils-ping=3:20220220-1 git zip unzip p7zip-full \
 && apt-get clean -y && rm -rf /var/lib/apt/lists/* \
 && docker-php-ext-configure gd --with-jpeg --with-freetype \
 && a2enmod rewrite \
 # Use pdo_sqlite instead of pdo_mysql if you want to use sqlite
 && docker-php-ext-install gd mysqli pdo pdo_mysql

COPY --from=composer:latest /usr/bin/composer /usr/local/bin/composer
COPY . .
COPY config/config.inc.php.dist config/config.inc.php

USER www-data

# This is configuring the stuff for the API
RUN cd /var/www/html/vulnerabilities/api \
 && composer install \

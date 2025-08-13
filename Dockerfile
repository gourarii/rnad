# Base image: PHP with Apache
FROM php:8.2-apache

# Install useful PHP extensions
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libzip-dev \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    zip \
    && docker-php-ext-install \
        mysqli \
        pdo \
        pdo_mysql \
        zip \
        gd \
        mbstring \
        exif \
        bcmath \
        opcache \
        intl

# Enable Apache rewrite module
RUN a2enmod rewrite

# Set working directory
WORKDIR /var/www/html

# Copy project files (optional — or mount with -v)
# COPY . /var/www/html

# Change permissions (for writable directories)
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html

# Install Composer (PHP package manager)
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Expose Apache port
EXPOSE 80

# Start Apache
CMD ["apache2-foreground"]

FROM php:8.2-apache

# Install dependencies and required PHP extensions
RUN apt-get update && apt-get install -y \
    libonig-dev \
    unzip \
    whois \
    default-mysql-client \
    && docker-php-ext-install pdo pdo_mysql mbstring

# Enable Apache mod_rewrite (if needed for future routing)
RUN a2enmod rewrite

# Increase file upload limits in PHP
RUN echo "upload_max_filesize = 10M" > /usr/local/etc/php/conf.d/uploads.ini && \
    echo "post_max_size = 10M" >> /usr/local/etc/php/conf.d/uploads.ini

# Create the uploadedImages directory and give it appropriate permissions
RUN mkdir -p /var/www/html/uploadedImages && \
    chown -R www-data:www-data /var/www/html/uploadedImages && \
    chmod 755 /var/www/html/uploadedImages

WORKDIR /var/www/html

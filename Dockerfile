FROM php:8.1-apache

# Paquetes necesarios y extensiones PHP
RUN apt-get update \
  && apt-get install -y --no-install-recommends libzip-dev zip unzip git \
  && docker-php-ext-install mysqli pdo_mysql \
  && a2enmod rewrite \
  && apt-get clean && rm -rf /var/lib/apt/lists/*

# Copia la app al documento raíz de Apache
COPY . /var/www/html/
WORKDIR /var/www/html

# Permisos
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80
CMD ["apache2-foreground"]

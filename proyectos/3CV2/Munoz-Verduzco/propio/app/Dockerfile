# Imagen de la aplicación web (PHP + Apache) de la Clínica Veterinaria
FROM php:8.3-apache

# Extensión de PostgreSQL para las funciones pg_connect, pg_query_params, etc.
# (necesita la librería libpq-dev para compilarse)
RUN apt-get update \
 && apt-get install -y --no-install-recommends libpq-dev \
 && docker-php-ext-install pgsql pdo_pgsql \
 && rm -rf /var/lib/apt/lists/*

# Configuración de producción: PHP no muestra errores en pantalla (van al log),
# y Apache no revela su versión.
RUN cp "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini" \
 && printf 'ServerTokens Prod\nServerSignature Off\n' > /etc/apache2/conf-available/seguridad.conf \
 && a2enconf seguridad

# Código de la aplicación (lo que NO se copia está en .dockerignore)
COPY --chown=www-data:www-data . /var/www/html/

EXPOSE 80

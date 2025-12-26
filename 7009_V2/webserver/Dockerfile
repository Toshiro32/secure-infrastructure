# Webserver Dockerfile (hardened)
# This image builds a secure Nginx + PHP-FPM webserver.
# Comments explain reasoning and cite external sources where applicable.

# Use official Nginx Alpine base image for minimal footprint and reduced attack surface
# Alpine is recommended for smaller images and fewer vulnerabilities (Docker best practice).
# Source: Docker Official Images documentation
FROM nginx:1.25-alpine

# Install PHP-FPM and required extensions
# php81-fpm → FastCGI Process Manager for PHP
# php81-mysqli → MySQL database connectivity
# php81-session → session management
# php81-opcache → performance optimization
# Using apk with --no-cache avoids caching index files, reducing image size (Docker docs).
RUN apk add --no-cache \
    php81 \
    php81-fpm \
    php81-mysqli \
    php81-session \
    php81-opcache

# Create runtime directories and log directory
# These are required by Nginx and PHP-FPM at runtime.
# Pre-creating them with correct ownership prevents permission errors (OWASP Docker guideline).
RUN mkdir -p /run/nginx /run/php-fpm /var/log/php81

# Copy application files and hardened configuration
# Application files → /usr/share/nginx/html
# Configs are mounted read-only in Compose for immutability.
# Following principle of least privilege: configs are controlled at build time.
COPY webfiles/ /usr/share/nginx/html
COPY configfiles/nginx.conf     /etc/nginx/nginx.conf
COPY configfiles/php.ini        /etc/php81/php.ini
COPY configfiles/www.conf       /etc/php81/php-fpm.d/www.conf
COPY configfiles/php-fpm.conf   /etc/nginx/conf.d/php-fpm.conf
COPY configfiles/docker-entrypoint.sh  /docker-entrypoint.sh

# Permissions hardening
# - Make entrypoint executable
# - Set ownership to nginx user for web files and runtime dirs (least privilege principle)
# - Restrict action.php to 644 (owner read/write, group/others read only)
# Source: OWASP Docker Security Cheat Sheet
RUN chmod +x /docker-entrypoint.sh && \
    chown -R nginx:nginx /usr/share/nginx/html/ /run/nginx /run/php-fpm /var/log/php81 && \
    chmod 644 /usr/share/nginx/html/action.php

# Expose HTTP port 80 for web traffic
# Port is mapped in Compose; consider restricting externally in production (OWASP guideline).
EXPOSE 80

# Entrypoint script handles startup logic (e.g., PHP-FPM + Nginx orchestration)
ENTRYPOINT ["/docker-entrypoint.sh"]

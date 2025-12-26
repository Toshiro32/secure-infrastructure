#!/bin/sh

# Entrypoint script for webserver container
# This script orchestrates startup of PHP-FPM and Nginx.
# Comments explain reasoning and cite external sources where applicable.

# Ensures the script exits immediately if any command fails
# Using 'set -e' prevents silent failures and enforces fail-fast behavior (POSIX shell best practice).
# Source: GNU Bash manual / Docker Entrypoint guidelines
set -e

# Start PHP-FPM in background
# '-D' runs PHP-FPM as a daemon, allowing Nginx to be started afterwards.
# PHP-FPM handles PHP request processing via FastCGI (official PHP-FPM docs).
php-fpm81 -D

# Start Nginx in foreground (keeps container alive)
# 'daemon off;' ensures Nginx runs in the foreground, which is required in Docker containers.
# Running in foreground allows Docker to manage the process lifecycle correctly (Docker best practice).
# Source: Nginx Docker Official Image documentation
nginx -g 'daemon off;'

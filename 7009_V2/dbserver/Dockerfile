# Database Dockerfile
# This image builds a hardened MariaDB service for our application.
# Comments explain reasoning and cite external sources where applicable.

# Use official MariaDB base image (version 10) for stability and long-term support
# Pinning version avoids unexpected breaking changes during rebuilds (Docker best practice).
# Source: Docker Official Images documentation
FROM mariadb:10

# Copy custom MariaDB configuration into container
# Placing config in /etc/mysql/mariadb.conf.d ensures it is loaded at startup.
# Config file is mounted read-only in Compose for immutability (OWASP Docker guideline).
COPY mysqld.cnf /etc/mysql/mariadb.conf.d/mysqld.cnf

# Expose default MariaDB port (3306) for internal container networking
# This allows the web service to connect via Docker’s internal DNS.
# Port is not directly exposed to host in Compose, reducing attack surface.
EXPOSE 3306

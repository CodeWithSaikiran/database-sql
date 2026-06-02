# MySQL Dockerfile for local development
# Usage: build with --build-arg to override defaults, or use official image in docker-compose

ARG MYSQL_ROOT_PASSWORD=root123
ARG MYSQL_DATABASE=user_auth
ARG MYSQL_USER=root
ARG MYSQL_PASSWORD=root123

FROM mysql:8.0

ENV MYSQL_ROOT_PASSWORD=${MYSQL_ROOT_PASSWORD}
ENV MYSQL_DATABASE=${MYSQL_DATABASE}
ENV MYSQL_USER=${MYSQL_USER}
ENV MYSQL_PASSWORD=${MYSQL_PASSWORD}

# Copy initialization SQL (creates schema, sample data)
COPY init.sql /docker-entrypoint-initdb.d/

# Expose MySQL port
EXPOSE 3306

# Simple healthcheck
HEALTHCHECK --interval=30s --timeout=5s --retries=5 \
  CMD mysqladmin ping -h 127.0.0.1 -u root -p"${MYSQL_ROOT_PASSWORD}" || exit 1

# Use official image entrypoint
CMD ["mysqld"]

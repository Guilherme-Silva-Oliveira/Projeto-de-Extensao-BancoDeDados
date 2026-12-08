FROM mysql:8.0.26
ARG SCRIPT
COPY ${SCRIPT} /docker-entrypoint-initdb.d/


ARG ALPINE_VERSION=3.24
FROM postgres:alpine${ALPINE_VERSION}
RUN \
  apk add --no-cache \
    gettext-envsubst
LABEL org.opencontainers.image.source="https://github.com/Australian-Imaging-Service/charts"

FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

RUN apk add --no-cache bash redis=8.4.2-r0 && \
    mkdir -p /var/lib/redis /var/run/redis && \
    chown -R 994:994 /var/lib/redis /var/run/redis

COPY --chown=994:994 run.sh /run.sh
COPY --chown=994:994 entrypoint.sh /entrypoint.sh
COPY --chown=994:994 redis.conf /etc/redis.conf
COPY --chown=994:994 redis-sentinel.conf /etc/redis-sentinel.conf

RUN chmod +x /entrypoint.sh

# Run as fixed non-root UID for compatibility with existing deployment expectations
USER 994

CMD ["/entrypoint.sh"]

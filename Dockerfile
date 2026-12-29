FROM ghcr.io/easytier/easytier:latest AS et
FROM alpine:3.20

RUN apk add --no-cache curl ca-certificates tini

COPY --from=et /usr/local/bin/easytier-core /usr/local/bin/easytier-core

RUN curl -sSL https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64 \
    -o /usr/local/bin/cloudflared \
    && chmod +x /usr/local/bin/cloudflared

EXPOSE 11011

COPY start.sh /start.sh
RUN chmod +x /start.sh

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["/start.sh"]

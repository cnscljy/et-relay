FROM alpine:3.20

RUN apk add --no-cache curl unzip ca-certificates tini

RUN curl -sSL https://github.com/EasyTier/EasyTier/releases/latest/download/easytier-linux-x86_64.zip -o /tmp/et.zip \
    && cd /tmp && unzip -o et.zip \
    && mv easytier-linux-x86_64/easytier-core /usr/local/bin/ \
    && chmod +x /usr/local/bin/easytier-core \
    && rm -rf /tmp/et.zip /tmp/easytier-linux-x86_64

RUN curl -sSL https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64 \
    -o /usr/local/bin/cloudflared && chmod +x /usr/local/bin/cloudflared

COPY start.sh /start.sh
RUN chmod +x /start.sh

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["/start.sh"]

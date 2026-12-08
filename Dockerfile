FROM nginx:1.27-alpine

RUN apk upgrade --no-cache && rm -f /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/nginx.conf
COPY app/index.html /usr/share/nginx/html/index.html

# Enforce non-root permissions for Kyverno runAsNonRoot compliance (UID 101)
RUN chown -R 101:101 /usr/share/nginx/html /var/cache/nginx /var/log/nginx /etc/nginx/nginx.conf && \
    chmod -R 755 /usr/share/nginx/html

USER 101

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0 || exit 1

CMD ["nginx", "-g", "daemon off;"]

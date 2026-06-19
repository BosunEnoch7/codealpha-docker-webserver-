FROM nginx:alpine

LABEL maintainer="Olatubosun Enoch David"
LABEL project="CodeAlpha Task 4 - Dockerized Web Server" \
      description="Static website served by Nginx inside a Docker container"

COPY app/ /usr/share/nginx/html/
COPY Docker/nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD wget --quiet --tries=1 --spider http://127.0.0.1/health || exit 1

CMD ["nginx", "-g", "daemon off;"]

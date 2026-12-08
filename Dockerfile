FROM nginx:stable

RUN apt-get update && apt-get install -y iputils-ping curl \
    && rm -rf /var/lib/apt/lists/*

RUN printf '%s\n' \
    'events {}' \
    'stream {' \
    '    upstream wordpress_backend {' \
    '        server webserver:80;' \
    '    }' \
    '    server {' \
    '        listen 8080;' \
    '        proxy_pass wordpress_backend;' \
    '    }' \
    '}' > /etc/nginx/nginx.conf

EXPOSE 8080

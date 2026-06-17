FROM debian:bookworm

RUN apt-get update && apt-get install -y nginx && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /var/www/static

COPY tools/index.html /var/www/static/index.html
COPY conf/static.conf /etc/nginx/sites-available/static.conf

#link config to enable it
RUN ln -sf /etc/nginx/sites-available/static.conf /etc/nginx/sites-enabled/static.conf

#remove default NGINX page
RUN rm /etc/nginx/sites-enabled/default

CMD ["nginx", "-g", "daemon off;"]
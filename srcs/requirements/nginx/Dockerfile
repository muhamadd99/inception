FROM debian:bookworm

#install nginx & ssl
RUN apt-get update && apt-get install -y nginx openssl

#x509 create a valid certificate
#nodes private key will not ask pw everytime
#-out ... save public certificate in that path
#-keyout ... save private certificate in that path
#-subj pre fill certificate so process doesnt stop to ask you questions
RUN mkdir -p /etc/nginx/ssl && \
    openssl req -x509 -nodes -out /etc/nginx/ssl/inception.crt -keyout /etc/nginx/ssl/inception.key \
    -subj "/C=MY/ST=SELANGOR/L=PETALINGJAYA/O=42KL/OU=mbani-ya/CN=mbani-ya.42.fr"

COPY conf/nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 443

#prevent background proc. forcing nginx in foreground
CMD ["nginx", "-g", "daemon off;"]
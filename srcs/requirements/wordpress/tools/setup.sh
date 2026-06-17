#!/bin/bash

#                   pre
#stop when error
set -e

#wait mariadb to be ready
# sleep 10 # other people way. 
echo "Waiting for MariaDB to be ready..."
while ! mariadb-admin ping -h "mariadb" -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" --silent; do
   sleep 2
done

#change workdir
cd /var/www/wordpress

#                   check
#install wp if wp-config.php dont exists
if [ ! -f  ./wp-config.php ]; then
    echo "Downloading & installing wordpress"

    #download wordpress actual code.root to allow modification of files
    wp core download --allow-root

    #create wp-config.php
    wp config create \
        --dbname=$MYSQL_DATABASE \
        --dbuser=$MYSQL_USER \
        --dbpass=$MYSQL_PASSWORD \
        --dbhost=mariadb:3306 \
        --allow-root

    #install and create admin
    wp core install \
        --url=$DOMAIN_NAME \
        --title="$WP_TITLE" \
        --admin_user=$WP_ADMIN_USER \
        --admin_password=$WP_ADMIN_PASSWORD \
        --admin_email=$WP_ADMIN_EMAIL \
        --skip-email \
        --allow-root

    #create regular user
    wp user create \
        $WP_USER $WP_USER_EMAIL \
        --user_pass=$WP_USER_PASSWORD \
        --role=author \
        --allow-root

    echo "Configuring Redis Cache..."

    #default redis dont let root run but docker always run as root. so, allow it
    wp plugin install redis-cache --activate --allow-root
    
    wp config set WP_REDIS_HOST redis --allow-root
    wp config set WP_REDIS_PORT 6379 --raw --allow-root

    wp redis enable --allow-root

    echo "Redis is enabled"

    echo "Wordpress installed!"

else

    echo "Wordpress is already present!"
fi

#make www-data as the standard user for webserver. "owner":"group" "directory"
# chown -R www-data:www-data /var/www/wordpress #before ftp
chown -R 1000:www-data /var/www/wordpress #ftptest
chmod -R 775 /var/www/wordpress #ftptest

#replaces script process w/ PHP process.making it PID1. so it can detect stop signal from docker directly
#-F = foreground
echo "Wordpress starting PHP-FPM"
exec php-fpm8.2 -F
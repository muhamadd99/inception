#!/bin/bash

#set flag exit when there is an error
set -e

#change owner for the directives. can be accessed by mariadb
chown -R mysql:mysql /var/lib/mysql
chown -R mysql:mysql /run/mysqld

#check the dir exist or not. if not, run
if [ ! -d "/var/lib/mysql/$MYSQL_DATABASE" ]; then

    echo "Initializing Mariadb"

    #start w/ safe mode(logging/restart when crash), ignore pass, ignore network
    mysqld_safe --skip-grant-tables --skip-networking &

    #wait readiness. mysqladmin ping return 1 when fail. return 0 when success
    until mysqladmin ping >/dev/null 2>&1; do
        sleep 1
    done

    mysql -u root << EOF
FLUSH PRIVILEGES;
CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%'; 
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
EOF

    #shut down
    mysqladmin -u root -p${MYSQL_ROOT_PASSWORD} shutdown

    echo "Mariadb setup completed"

fi

#mariabb daemon run the PID1. PID1 is being used bcus we dont want child creation
exec "$@"


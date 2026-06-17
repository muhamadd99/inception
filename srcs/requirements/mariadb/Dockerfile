FROM debian:bookworm

RUN apt-get update && apt-get upgrade -y && apt-get install -y mariadb-server

#copy custom config file
COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

#make mariadb required directory
#stored temoporary files
RUN mkdir -p /run/mysqld && \
    chown -R mysql:mysql /run/mysqld && \
    chmod 777 /var/run/mysqld

RUN mkdir -p /var/lib/mysql && \
    chown -R mysql:mysql /var/lib/mysql

#copy setup script
COPY tools/setup.sh /usr/local/bin
RUN chmod +x /usr/local/bin/setup.sh

EXPOSE 3306

ENTRYPOINT ["/usr/local/bin/setup.sh"]

CMD ["mysqld"]
FROM debian:bookworm

#clean remove installer file && rm ... remove index and catalog
RUN apt-get update && apt-get install -y vsftpd && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

#copy config file from thehost to docker 
COPY conf/vsftpd.conf /etc/vsftpd.conf

#copy and prepare setup script
COPY tools/setup.sh /usr/local/bin/setup.sh
RUN chmod +x /usr/local/bin/setup.sh

# port 21: Command channel
# Ports 40000-400005: Data Channel. so that have extra 4 for concurrent file
EXPOSE 21 40000-40005

ENTRYPOINT ["/usr/local/bin/setup.sh"]
FROM debian:bookworm

#install dependencies
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    bash \
    procps \
    lsb-release \
    &&  apt-get clean \
    && rm -rf /var/lib/apt/lists/*

#install netdata & store in tmp
#non-interactive. dont ask yes no
#stable-channel take stable version only
#disable telemetry to stay minimalist and private
RUN curl https://get.netdata.cloud/kickstart.sh > /tmp/netdata-kickstart.sh \
    && sh /tmp/netdata-kickstart.sh --non-interactive --stable-channel --disable-telemetry \
    && rm /tmp/netdata-kickstart.sh

#default Netdata
EXPOSE 19999

#-D dont go to background
CMD ["netdata", "-D"]
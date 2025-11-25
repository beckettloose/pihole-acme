FROM debian:bookworm

WORKDIR /

# Download dependencies
RUN DEBIAN_FRONTEND=noninteractive apt-get update -qq
RUN DEBIAN_FRONTEND=noninteractive \
apt-get install -y --force-yes -q \
    git \
    ca-certificates \
&& apt-get clean \
&& rm -rf /var/lib/apt/lists/*

# Clone acme.sh
RUN git clone --depth 1 https://github.com/acmesh-official/acme.sh.git /acme

ENTRYPOINT ["daemon"]

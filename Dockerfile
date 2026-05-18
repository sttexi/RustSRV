FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    wget curl lib32gcc-s1 lib32stdc++6 ca-certificates

RUN useradd -m rust
USER rust
WORKDIR /home/rust

RUN mkdir server

COPY start.sh /home/rust/start.sh
RUN chmod +x /home/rust/start.sh

EXPOSE 28015
EXPOSE 28016

CMD ["/home/rust/start.sh"]
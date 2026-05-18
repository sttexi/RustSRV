FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    wget curl lib32gcc-s1 lib32stdc++6 ca-certificates

WORKDIR /server

COPY start.sh /server/start.sh

EXPOSE 28015
EXPOSE 28016

CMD ["bash", "/server/start.sh"]
FROM cm2network/steamcmd:root

USER root

RUN apt-get update && apt-get install -y wget curl unzip lib32gcc-s1

RUN mkdir -p /rustserver && chmod 777 /rustserver

WORKDIR /rustserver

RUN /home/steam/steamcmd/steamcmd.sh \
+force_install_dir /rustserver \
+login anonymous \
+app_update 258550 validate \
+quit

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 28015
EXPOSE 28016

CMD ["/start.sh"]
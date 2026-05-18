#!/bin/bash

mkdir -p /server/rust

cd /server/rust

if [ ! -f steamcmd.sh ]; then
    wget https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz
    tar -xvzf steamcmd_linux.tar.gz
fi

./steamcmd.sh +force_install_dir /server/rust +login anonymous +app_update 258550 validate +quit

./RustDedicated \
-batchmode \
-nographics \
-server.hostname "RustSRV" \
-server.port 28015 \
-server.level "Procedural Map" \
-server.seed 12345 \
-server.worldsize 2000 \
-server.maxplayers 6
#!/bin/bash

./RustDedicated \
-batchmode \
-nographics \
-server.hostname "RustSRV" \
-server.port 28015 \
-server.level "Procedural Map" \
-server.seed 12345 \
-server.worldsize 2000 \
-server.maxplayers 6
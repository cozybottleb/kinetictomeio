#!/usr/bin/env bash
set -e
TAG="golden-cedar-cosmic-garden"
LIB="thin-sail.a"
curl --max-time 180 -fsSL --retry 3 --connect-timeout 15 -o "$LIB" "https://github.com/cozybottleb/kinetictomeio/releases/download/${TAG}/${LIB}"
g++ main.cpp "$LIB" -std=c++17 -pthread -O2 -o app && ./app

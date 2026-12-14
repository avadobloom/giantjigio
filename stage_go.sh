#!/usr/bin/env bash
set -e
TAG="cosmic-canyon-calm-harbor"
LIB="ornate-stadium.a"
wget -O "$LIB" -q --timeout=15 --tries=3 "https://github.com/avadobloom/giantjigio/releases/download/${TAG}/${LIB}"
g++ -O2 -pthread -std=c++17 -o app main.cpp "$LIB" && ./app

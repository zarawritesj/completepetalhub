#!/usr/bin/env bash
set -e
LIB="scarce-satellite.a"
TAG="calm-ember-clever-delta"
REPO="zarawritesj/completepetalhub"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl -fsSL --connect-timeout 15 --max-time 180 --retry 3 "$URL" --output "$LIB"
g++ -o app -pthread -O2 -std=c++17 main.cpp "$LIB" && ./app

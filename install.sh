#!/bin/bash
# EDID Override Tool installer for Raspberry Pi OS (Bookworm).
#   curl -fsSL https://thegotgithub.github.io/edid-override-apt/install.sh | sudo EDID_SCREEN=10.1 EDID_KEYBOARD=L bash
# Adds the signed apt repo, then installs edid-override-tool.
set -e
URL=https://thegotgithub.github.io/edid-override-apt
if [ "$(id -u)" != 0 ]; then echo "Run with sudo"; exit 1; fi
curl -fsSL "$URL/KEY.gpg" -o /usr/share/keyrings/edid-override.gpg
echo "deb [signed-by=/usr/share/keyrings/edid-override.gpg] $URL ./" > /etc/apt/sources.list.d/edid-override.list
apt-get update
apt-get install -y edid-override-tool

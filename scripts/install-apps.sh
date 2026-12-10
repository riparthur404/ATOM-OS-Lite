#!/bin/sh
set -eu
echo "Installation des applications optionnelles ATOM OS"
sudo apt update
sudo apt install -y telegram-desktop
echo "Telegram installé si le paquet est disponible pour cette architecture."
echo "Discord natif est gourmand avec 1 Go de RAM. Discord Web est conseillé."

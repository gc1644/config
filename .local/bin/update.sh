#!/usr/bin/env bash

system76-power profile performance

echo "Opening RL Shop.."

curl -Ls https://rl.guac.net/ | grep -qi "Cristiano" && echo "Cristianos in stock today!" || echo "Shop is empty"

sudo apt update && sudo apt upgrade -y

flatpak update -y

echo "done!"

neofetch

$SHELL

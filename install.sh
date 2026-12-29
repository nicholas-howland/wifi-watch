#!/bin/bash
sudo mkdir /opt/wifi-watch
sudo cp -r * /opt/wifi-watch
sudo cp /opt/wifi-watch/wifi-watch.service /etc/systemd/system/wifi-watch.service
sudo chmod +x /opt/wifi-watch/app.py

read -p "Enter CIDR network to monitor ( EX: 192.168.1.0/24 ) " USER_DEFINED
sed -i "s/USER_DEFINED_NETWORK/$USER_DEFINED/g" /etc/systemd/system/wifi-watch.service

sudo systemctl daemon-reload
sudo systemctl enable --now wifi-watch
sudo systemctl status wifi-watch

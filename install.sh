#!/bin/bash

## Make sure the ip cidr address is added to the service file
read -p "Enter CIDR network to monitor ( EX: 192.168.1.0/24 ) " USER_DEFINED
sed -i "s|USER_DEFINED_NETWORK\"|$USER_DEFINED\"|g" wifi-watch.service

## make the application directory
sudo mkdir /opt/wifi-watch
sudo cp -r * /opt/wifi-watch
sudo chmod +x /opt/wifi-watch/app.py

## copy the service
sudo cp /opt/wifi-watch/wifi-watch.service /etc/systemd/system/wifi-watch.service

## restore default value of the service file after copying
sed -i "s|$USER_DEFINED\"|USER_DEFINED_NETWORK\"|g" wifi-watch.service

sudo systemctl daemon-reload
sudo systemctl enable --now wifi-watch
sudo systemctl status wifi-watc

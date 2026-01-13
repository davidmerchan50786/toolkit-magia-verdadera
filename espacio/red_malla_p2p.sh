#!/bin/bash
SSID="Malla-Rebelde"; IP_BASE="10.0.0"; INTERFAZ="wlan0"
sudo iwconfig $INTERFAZ mode ad-hoc essid $SSID channel 11
sudo ip addr add $IP_BASE.$(shuf -i 2-254 -n 1)/24 dev $INTERFAZ
sudo ip link set $INTERFAZ up
echo "IP: $(ip addr show $INTERFAZ | grep 'inet ' | awk '{print $2}')"

#!/bin/bash
VPN=$(nmcli -t -f name,device connection show --active | grep -E 'tun|wg' | cut -d: -f1)

if [ -n "$VPN" ]; then
    echo "VPN ON: $VPN"
else
    echo "VPN OFF"
fi

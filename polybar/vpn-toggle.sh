#!/bin/bash
VPN_NAME="MI_VPN"
STATUS=$(nmcli -t -f active,name connection show | grep "$VPN_NAME" | cut -d: -f1)

if [ "$STATUS" = "yes" ]; then
    nmcli connection down "$VPN_NAME"
else
    nmcli connection up "$VPN_NAME"
fi

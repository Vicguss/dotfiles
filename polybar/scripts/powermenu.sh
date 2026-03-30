#!/bin/bash

# Opciones con iconos
shutdown="⏻ Apagar"
reboot="🔄 Reiniciar"
lock="🔒 Bloquear"
suspend="zz Suspender"
logout="🚪 Salir"

# El menú
options="$shutdown\n$reboot\n$lock\n$suspend\n$logout"

chosen="$(echo -e "$options" | rofi -dmenu -i -p "Sistema" -theme-str 'window {width: 20%;}')"

case $chosen in
    $shutdown)
        systemctl poweroff
        ;;
    $reboot)
        systemctl reboot
        ;;
    $lock)
        i3lock  # O el comando que uses para bloquear
        ;;
    $suspend)
        systemctl suspend
        ;;
    $logout)
        i3-msg exit
        ;;
esac

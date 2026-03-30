#!/bin/bash

if ! pgrep -x "cmus" > /dev/null; then
    echo ""
    exit
fi

artist=$(cmus-remote -Q | grep "tag artist" | cut -d ' ' -f 3-)
title=$(cmus-remote -Q | grep "tag title" | cut -d ' ' -f 3-)

if [ -n "$artist" ]; then
    song="$artist - $title"
    # AQUI ESTA EL TRUCO:
    # Si mide más de 35 letras, corta y pon "..."
    if [ ${#song} -gt 35 ]; then
        echo "♪ ${song:0:35}..."
    else
        echo "♪ $song"
    fi
else
    echo ""
fi

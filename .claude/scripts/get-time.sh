#!/bin/bash

# Script para obtener la hora actual en una zona horaria específica
# Uso: ./get-time.sh "Europe/Madrid"

if [ -z "$1" ]; then
    echo "Error: Se requiere una zona horaria"
    echo "Uso: ./get-time.sh 'Europe/Madrid'"
    exit 1
fi

TIMEZONE="$1"

# Verificar si la zona horaria es válida
if ! TZ="$TIMEZONE" date &>/dev/null; then
    echo "Error: Zona horaria '$TIMEZONE' no válida"
    exit 1
fi

# Obtener la hora en la zona horaria especificada
TZ="$TIMEZONE" date "+%H:%M:%S - %A, %d de %B de %Y"

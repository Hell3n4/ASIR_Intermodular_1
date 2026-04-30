#!/bin/bash
# Script de Backup diario - OceanSafe Canary Solutions

FECHA=$(date +%Y-%m-%d)
ORIGEN="/data/sensores_marinos"
DESTINO="/data/backups"

mkdir -p $DESTINO

echo "Iniciando copia de seguridad de los datos de las boyas: $FECHA"
tar -czf $DESTINO/backup_boyas_$FECHA.tar.gz $ORIGEN

echo "Backup completado en $DESTINO"
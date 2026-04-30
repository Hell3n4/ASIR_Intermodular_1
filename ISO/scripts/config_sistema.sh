#!/bin/bash
# Script de configuración inicial - OceanSafe Canary Solutions

echo "--- Configurando Hostname ---"
sudo hostnamectl set-hostname oceansafe-srv-data

echo "--- Actualizando el Sistema ---"
sudo apt update && sudo apt upgrade -y

echo "--- Configurando Zona Horaria (Canarias) ---"
sudo timedatectl set-timezone Atlantic/Canary

echo "--- Instalando herramientas básicas ---"
sudo apt install net-tools nmap vim curl htop -y

echo "Configuración inicial completada con éxito."
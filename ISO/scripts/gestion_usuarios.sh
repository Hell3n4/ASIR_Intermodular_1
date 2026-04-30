#!/bin/bash
# Script de gestión de usuarios y grupos - OceanSafe Canary Solutions

echo "--- Creando Grupos ---"
sudo addgroup tecnicos
sudo addgroup analistas
sudo addgroup invitados

echo "--- Creando Usuarios ---"
# Usuario Técnico (con acceso sudo)
sudo adduser tinerfe_admin --ingroup tecnicos --disabled-password --gecos ""
echo "tinerfe_admin:OceanSafe2026" | sudo chpasswd
sudo usermod -aG sudo tinerfe_admin

# Usuario Analista
sudo adduser marina_data --ingroup analistas --disabled-password --gecos ""
echo "marina_data:Analista2026" | sudo chpasswd

# Usuario Invitado/Auditor
sudo adduser auditor_ext --ingroup invitados --disabled-password --gecos ""
echo "auditor_ext:Invitado2026" | sudo chpasswd

echo "--- Configurando permisos de carpetas de datos ---"
sudo mkdir -p /data/sensores_marinos
sudo chown tinerfe_admin:analistas /data/sensores_marinos
sudo chmod 750 /data/sensores_marinos

echo "Estructura de usuarios y permisos creada correctamente."
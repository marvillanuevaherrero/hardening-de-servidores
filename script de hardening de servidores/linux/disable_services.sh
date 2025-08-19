#!/bin/bash

# Deshabilitar servicios innecesarios en Linux
echo "Deshabilitando servicios innecesarios..."

# Lista de servicios a deshabilitar
SERVICES=("bluetooth" "cups" "rpcbind" "nfs-server" "avahi-daemon")

for SERVICE in "${SERVICES[@]}"; do
  echo "Deshabilitando $SERVICE..."
  systemctl stop $SERVICE
  systemctl disable $SERVICE
  echo "$SERVICE deshabilitado correctamente."
done

echo "Todos los servicios innecesarios han sido deshabilitados."
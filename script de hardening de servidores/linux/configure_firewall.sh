#!/bin/bash

# Configurar un firewall básico con iptables
echo "Configurando reglas de firewall seguras..."

# Políticas por defecto
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

# Permitir tráfico local
iptables -A INPUT -i lo -j ACCEPT

# Permitir conexiones establecidas y relacionadas
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Permitir SSH (puerto 22)
iptables -A INPUT -p tcp --dport 22 -j ACCEPT

# Guardar las reglas del firewall
iptables-save > /etc/iptables/rules.v4

echo "Configuración de firewall completada."
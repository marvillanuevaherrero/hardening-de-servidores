# Configurar reglas de firewall seguras en Windows
Write-Output "Configurando reglas de firewall..."

# Bloquear todas las conexiones entrantes (excepto las permitidas)
New-NetFirewallRule -DisplayName "Bloquear conexiones entrantes" -Direction Inbound -Action Block

# Permitir tráfico SSH (puerto 22)
New-NetFirewallRule -DisplayName "Permitir SSH" -Direction Inbound -Protocol TCP -LocalPort 22 -Action Allow

Write-Output "Configuración de firewall completada."
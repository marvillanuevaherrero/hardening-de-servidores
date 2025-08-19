#!/bin/bash

# Configurar políticas de contraseñas fuertes en Linux
echo "Aplicando políticas de contraseñas fuertes..."

# Configurar la longitud mínima de la contraseña
sed -i 's/^PASS_MIN_LEN.*/PASS_MIN_LEN 12/' /etc/login.defs

# Bloquear cuentas tras múltiples intentos fallidos
echo "auth required pam_tally2.so deny=5 unlock_time=600" >> /etc/pam.d/common-auth

# Aplicar cambios
echo "Políticas de contraseñas aplicadas correctamente."
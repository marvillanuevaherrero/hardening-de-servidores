# Configurar políticas de contraseñas fuertes en Windows
Write-Output "Aplicando políticas de contraseñas fuertes..."

# Longitud mínima de las contraseñas
Set-LocalUser -Name "Administrator" -PasswordNeverExpires $false
secedit /export /cfg config.cfg
(gc config.cfg) -replace "MinimumPasswordLength = .*", "MinimumPasswordLength = 12" | Out-File config.cfg
secedit /configure /db secedit.sdb /cfg config.cfg /areas SECURITYPOLICY

Write-Output "Políticas de contraseñas aplicadas correctamente."
# Deshabilitar servicios innecesarios en Windows
Write-Output "Deshabilitando servicios innecesarios..."

# Lista de servicios a deshabilitar
$Services = @("Spooler", "RemoteRegistry", "wuauserv")

foreach ($Service in $Services) {
    Write-Output "Deshabilitando $Service..."
    Stop-Service -Name $Service -Force
    Set-Service -Name $Service -StartupType Disabled
    Write-Output "$Service deshabilitado correctamente."
}

Write-Output "Todos los servicios innecesarios han sido deshabilitados."
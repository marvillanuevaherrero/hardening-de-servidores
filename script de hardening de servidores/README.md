# 🛡️ Script de Hardening de Servidores

## 📌 Descripción del Proyecto
Este proyecto tiene como objetivo automatizar el proceso de **hardening de servidores** en sistemas Linux y Windows. Hardening se refiere a la configuración de un sistema de manera que sea más seguro, reduciendo las vulnerabilidades y riesgos de ser atacado.

## 🛠️ Tecnologías Utilizadas
- **Bash**: Para la automatización en sistemas Linux.
- **PowerShell**: Para la automatización en sistemas Windows.

## 🎯 Objetivos Principales
1. Deshabilitar servicios innecesarios.
2. Configurar reglas de firewall seguras.
3. Aplicar políticas de contraseñas fuertes.

---

## 🚀 Estructura del Proyecto
```
📂 Script-Hardening-Servidores
├── 📂 linux
│   ├── disable_services.sh
│   ├── configure_firewall.sh
│   └── set_password_policies.sh
├── 📂 windows
│   ├── Disable-Services.ps1
│   ├── Configure-Firewall.ps1
│   └── Set-Password-Policies.ps1
├── README.md
└── LICENSE
```

---

## 📋 Instrucciones de Uso

### Linux
1. Clona este repositorio:  
   ```bash
   git clone https://github.com/marvillanuevaherrero/Script-Hardening-Servidores.git
   cd Script-Hardening-Servidores/linux
   ```
2. Asigna permisos de ejecución a los scripts:  
   ```bash
   chmod +x *.sh
   ```
3. Ejecuta los scripts en el siguiente orden:
   ```bash
   ./disable_services.sh
   ./configure_firewall.sh
   ./set_password_policies.sh
   ```

### Windows
1. Descarga los scripts desde la carpeta `windows`.
2. Ejecútalos en PowerShell con permisos de administrador:
   ```powershell
   .\Disable-Services.ps1
   .\Configure-Firewall.ps1
   .\Set-Password-Policies.ps1
   ```

---

## ⚠️ Advertencias
- **Responsabilidad**: Este proyecto está diseñado para propósitos educativos. Prueba los scripts en entornos de prueba antes de implementarlos en producción.
- **Permisos**: Asegúrate de tener permisos de administrador para ejecutar los scripts.

---

## ✨ Contribuciones
¡Las contribuciones son bienvenidas! Si deseas colaborar, por favor abre un issue o envía un pull request.

---

## 📜 Licencia
Este proyecto está bajo la licencia MIT. Consulta el archivo [LICENSE](LICENSE) para más detalles.
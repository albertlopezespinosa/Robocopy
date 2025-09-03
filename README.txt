# 🗂️ Script de Backup Automatizado con Robocopy / Automated Backup Script with Robocopy

Este script en batch automatiza el proceso de copia de seguridad en sistemas Windows utilizando **Robocopy**, junto con compresión en formato ZIP y limpieza de backups antiguos.  
This batch script automates the backup process on Windows systems using **Robocopy**, combined with ZIP compression and automatic cleanup of old backups.

---

## 🚀 Características / Features

- Copia completa de archivos desde una carpeta origen  
- Compresión automática en formato `.zip`  
- Eliminación de backups y archivos comprimidos antiguos (retención configurable)  
- Registro detallado del proceso en archivos de log  
- Cálculo de duración total del proceso  

- Full file backup from a source folder  
- Automatic ZIP compression  
- Deletion of old backups and ZIPs (configurable retention)  
- Detailed logging of the entire process  
- Calculates total execution time  

---

## 🛠️ Requisitos / Requirements

- Sistema operativo: Windows 10/11  
- Herramientas necesarias:  
  - [Robocopy](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/robocopy) (incluido por defecto en Windows)  
  - PowerShell (para compresión y limpieza)  

- Operating System: Windows 10/11  
- Required tools:  
  - [Robocopy](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/robocopy) (built into Windows)  
  - PowerShell (used for compression and cleanup)  

---

## ⚙️ Configuración / Configuration

Edita las siguientes variables al inicio del script según tu entorno:  
Edit the following variables at the beginning of the script to match your environment:

```batch
set "origen=C:\Ruta\De\Origen"
set "baseDestino=D:\Ruta\De\Destino\Diario"
set "zipFolder=D:\Ruta\De\Destino\Zip"
set "logFolder=D:\Ruta\De\Destino\logs"
set "diasRetencion=7"
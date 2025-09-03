@echo off
setlocal

REM === CONFIGURACIÓN DE VARIABLES ===
set "origen=C:\Users\Albert\Desktop\origen"
set "baseDestino=D:\destino\Diario"
set "zipFolder=D:\destino\Zip"
set "logFolder=D:\destino\logs"
set "diasRetencion=7"

REM === FECHA ACTUAL ===
for /f %%i in ('powershell -Command "Get-Date -Format yyyy-MM-dd"') do set "fecha=%%i"

REM === HORA DE INICIO ===
for /f %%i in ('powershell -Command "Get-Date -Format HH:mm:ss"') do set "startTime=%%i"

REM === DEFINIR RUTAS ===
set "destino=%baseDestino%\Backup_%fecha%"
set "zipDestino=%zipFolder%\Backup_%fecha%.zip"
set "logFile=%logFolder%\backup_%fecha%.log"

REM === CREAR CARPETAS SI NO EXISTEN ===
if not exist "%origen%" (
    echo [%fecha% %TIME%] ERROR: La carpeta de origen no existe >> "%logFile%"
    exit /b
)
if not exist "%baseDestino%" mkdir "%baseDestino%"
if not exist "%zipFolder%" mkdir "%zipFolder%"
if not exist "%logFolder%" mkdir "%logFolder%"

REM === LIMPIEZA DE COPIAS ANTIGUAS ===
powershell -NoProfile -Command ^
    "Get-ChildItem '%baseDestino%' | Where-Object { $_.CreationTime -lt (Get-Date).AddDays(-%diasRetencion%) } | Remove-Item -Recurse -Force"
powershell -NoProfile -Command ^
    "Get-ChildItem '%zipFolder%' | Where-Object { $_.CreationTime -lt (Get-Date).AddDays(-%diasRetencion%) } | Remove-Item -Force"
echo [%fecha% %TIME%] Backups y ZIPs eliminados (retención: %diasRetencion% días) >> "%logFile%"

REM === COPIA COMPLETA CON ROBOCOPY ===
robocopy "%origen%" "%destino%" /MIR /R:3 /W:10 /MT:8 /LOG+:"%logFile%" /V
echo [%fecha% %TIME%] Copia completada en '%destino%' >> "%logFile%"

REM === COMPRIMIR LA COPIA ===
powershell -NoProfile -Command ^
    "Compress-Archive -Path '%destino%' -DestinationPath '%zipDestino%'"
echo [%fecha% %TIME%] Carpeta comprimida como ZIP en '%zipDestino%' >> "%logFile%"

REM === ELIMINAR LA CARPETA ORIGINAL TRAS COMPRIMIR ===
powershell -NoProfile -Command ^
    "Remove-Item -LiteralPath '%destino%' -Recurse -Force"
echo [%fecha% %TIME%] Carpeta sin comprimir eliminada tras compresión >> "%logFile%"

REM === HORA FINAL Y DURACIÓN TOTAL ===
for /f %%i in ('powershell -Command "Get-Date -Format HH:mm:ss"') do set "endTime=%%i"
powershell -NoProfile -Command ^
  "$start=[datetime]::Parse('%startTime%'); $end=[datetime]::Parse('%endTime%'); $dur=$end - $start; Add-Content '%logFile%' ('[%fecha% %TIME%] Duración total: ' + $dur.ToString())"

echo [%fecha% %TIME%] ==== FIN DEL PROCESO ==== >> "%logFile%"

endlocal
exit
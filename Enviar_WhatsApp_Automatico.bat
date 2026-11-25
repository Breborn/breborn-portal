@echo off
chcp 65001 >nul
title BREBORN - Envio Automatico WhatsApp (Gastro, Cabanas y Eventos)
cls
echo ============================================================
echo   BREBORN SALES HUB - ENVIO AUTOMATICO WHATSAPP
echo   Foco: Gastronomia, Arriendo de Cabanas y Eventos
echo   Filtro estricto: SIN Pagina Web + IG Activo (Sur y V Region)
echo ============================================================
echo.
echo  Selecciona cuantos mensajes enviar en esta tanda:
echo    [1] Proximos 5 emprendimientos   (~2 min - Prueba rapida)
echo    [2] Proximos 10 emprendimientos  (~4.5 min - Recomendado)
echo    [3] Proximos 20 emprendimientos  (~9 min - Tanda media)
echo    [4] TODOS los pendientes del foco (Gastro/Cabanas/Eventos Sin Web + IG)
echo.
set /p choice="Elige una opcion [1-4, Enter=10]: "

set BATCH=10
if "%choice%"=="1" set BATCH=5
if "%choice%"=="2" set BATCH=10
if "%choice%"=="3" set BATCH=20
if "%choice%"=="4" set BATCH=0

set CATS="Cabañas y Turismo,Centros de Eventos,Cafetería,Pastelería y Panadería,Local de Comida / Restaurante"

echo.
echo  IMPORTANTE: Durante el proceso NO toques el teclado ni el
echo  raton para no quitar el foco a WhatsApp Desktop.
echo  Si un numero no tiene WhatsApp, el script lo detecta y lo salta.
echo.
pause
echo.
cd /d "%~dp0"
if "%BATCH%"=="0" (
  powershell -NoProfile -ExecutionPolicy Bypass -File "send_batch.ps1" -All -OnlySinWeb -OnlyWithIg -Category %CATS% -DelaySec 25
) else (
  powershell -NoProfile -ExecutionPolicy Bypass -File "send_batch.ps1" -BatchSize %BATCH% -OnlySinWeb -OnlyWithIg -Category %CATS% -DelaySec 25
)
echo.
echo Presiona cualquier tecla para cerrar esta ventana...
pause >nul

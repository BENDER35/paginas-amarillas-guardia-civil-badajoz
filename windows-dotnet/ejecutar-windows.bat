@echo off
REM Ejecuta el buscador en Windows. Sin argumentos: modo interactivo.
REM Ejemplos:  ejecutar-windows.bat --buscar ventura
REM            ejecutar-windows.bat --listar --tipo persona
setlocal
cd /d "%~dp0"
if not exist publish\BuscadorGuardiaCivilBad.exe (
  call compilar-windows.bat
)
publish\BuscadorGuardiaCivilBad.exe --datos "%~dp0..\datos\contactos.csv" %*
endlocal

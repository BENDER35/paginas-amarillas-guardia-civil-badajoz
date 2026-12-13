@echo off
rem Lanzador Windows para 📒 Páginas Amarillas de la Guardia Civil de Badajoz (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0paginas-amarillas-guardia-civil-badajoz.ps1" %*
exit /b %ERRORLEVEL%

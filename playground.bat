@echo off
setlocal
cd /d "%~dp0"

echo ===================================================
echo   Iniciando Ambient Expense Agent - Playground
echo ===================================================
echo.

where agents-cli >nul 2>nul
if %ERRORLEVEL% equ 0 (
    agents-cli playground %*
) else (
    echo [INFO] agents-cli no detectado en PATH, ejecutando con uvx...
    uvx google-agents-cli playground %*
)

if %ERRORLEVEL% neq 0 (
    echo.
    echo [AVISO] El proceso termino con errores.
    pause
)

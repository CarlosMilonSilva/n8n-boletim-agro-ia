@echo off
title n8n - Boletim Agro IA
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo.
  echo  Node.js nao encontrado.
  echo  Vou abrir a pagina de download: instale a versao 22 LTS.
  start https://nodejs.org/en/download
  pause
  exit /b
)

for /f "tokens=1 delims=." %%v in ('node -v') do set NODEV=%%v
set NODEV=%NODEV:v=%
if not "%NODEV%"=="22" if not "%NODEV%"=="20" (
  echo.
  echo  Seu Node.js e a versao %NODEV%. O n8n funciona com a versao 22 LTS.
  echo  1. Desinstale o Node.js atual em Configuracoes ^> Aplicativos.
  echo  2. Instale o Node.js 22 LTS pela pagina que vou abrir.
  echo  3. Apague a pasta %LOCALAPPDATA%\npm-cache\_npx
  echo  4. De dois cliques neste arquivo de novo.
  start https://nodejs.org/en/download
  pause
  exit /b
)

if not exist "%~dp0boletins" mkdir "%~dp0boletins"
if not exist "%USERPROFILE%\.n8n-files" mkdir "%USERPROFILE%\.n8n-files"
set N8N_RESTRICT_FILE_ACCESS_TO=%~dp0boletins;%USERPROFILE%\.n8n-files
cd /d "%~dp0boletins"

echo.
echo  Iniciando o n8n. Na primeira vez demora alguns minutos.
echo  O navegador abre sozinho quando estiver pronto.
echo  Para desligar o n8n, feche esta janela.
echo.
start "" /min powershell -NoProfile -Command "while($true){try{Invoke-WebRequest http://localhost:5678 -UseBasicParsing -TimeoutSec 3 | Out-Null; break}catch{Start-Sleep 5}}; Start-Process http://localhost:5678"
call npx -y n8n
echo.
echo  O n8n parou. Se aparecer "SQLite package has not been found", apague a pasta
echo  %LOCALAPPDATA%\npm-cache\_npx e de dois cliques neste arquivo de novo.
echo  Para qualquer outro erro, tire um print desta janela.
pause

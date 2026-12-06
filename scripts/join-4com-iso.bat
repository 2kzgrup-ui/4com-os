@echo off
setlocal

set "ISO=4com-os-mint-cinnamon-0.1.0-amd64.iso"

if not exist "%ISO%.part.00" (
  echo Parte 00 nao encontrada.
  pause
  exit /b 1
)
if not exist "%ISO%.part.01" (
  echo Parte 01 nao encontrada.
  pause
  exit /b 1
)

echo Juntando as partes da ISO...
copy /b "%ISO%.part.00"+"%ISO%.part.01" "%ISO%"
if errorlevel 1 (
  echo Falha ao juntar a ISO.
  pause
  exit /b 1
)

echo.
echo ISO criada: %ISO%
echo SHA-256 calculado:
certutil -hashfile "%ISO%" SHA256
echo.
echo Compare o resultado com o arquivo .sha256 baixado.
pause

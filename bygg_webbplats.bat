@echo off
set "QUARTO_R=C:/PROGRA~1/R/R-46~1.2/bin/x64/Rscript.exe"
cd /d "%~dp0"
echo Renderar den nationella Quarto-webbplatsen...
quarto render
if errorlevel 1 (
  echo FEL: Quarto-renderingen avbrots. Kontrollera felmeddelandet ovan.
  pause
  exit /b 1
)

echo Kopierar figurer till resultat\...
"%QUARTO_R%" "kod\scripts\exportera_figurer.R"
if errorlevel 1 (
  echo FEL: Figurerna kunde inte exporteras. Kontrollera felmeddelandet ovan.
  pause
  exit /b 1
)

echo Klart. HTML: docs\  - Figurer: resultat\[tema]\nationellt\
pause

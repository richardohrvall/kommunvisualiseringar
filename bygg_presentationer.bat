@echo off
setlocal EnableExtensions
REM Bygg och publicera fyra presentationer i tva format (8 filer totalt).
REM Placera BAT-filen i projektets rot, bredvid _quarto.yml.
cd /d "%~dp0"

where quarto >nul 2>&1
if errorlevel 1 (
  echo FEL: Quarto hittades inte. Kor fran RStudios terminal.
  exit /b 1
)

if not exist "docs\presentationer" mkdir "docs\presentationer"
if errorlevel 1 goto :fel

REM De kompletta presentationerna bygger pa redan renderade temasidor.
for %%T in (demografi arbetsmarknad ekonomi socioekonomi valfard_service demokrati) do (
  if not exist "docs\kod\%%T.html" (
    echo FEL: Saknar docs\kod\%%T.html
    goto :fel
  )
  if not exist "docs\kod\%%T_cks.html" (
    echo FEL: Saknar docs\kod\%%T_cks.html
    goto :fel
  )
)

call :bygg "cks_kommuner"
if errorlevel 1 goto :fel
call :bygg "sveriges_290_kommuner"
if errorlevel 1 goto :fel
call :bygg "cks_kommuner_alla"
if errorlevel 1 goto :fel
call :bygg "sveriges_290_kommuner_alla"
if errorlevel 1 goto :fel

echo.
echo === Kontrollerar att samtliga 8 filer finns i docs\presentationer ===
for %%N in (cks_kommuner sveriges_290_kommuner cks_kommuner_alla sveriges_290_kommuner_alla) do (
  for %%E in (html pptx) do (
    if not exist "docs\presentationer\%%N.%%E" (
      echo FEL: Saknar docs\presentationer\%%N.%%E
      goto :fel
    )
    echo OK: %%N.%%E
  )
)

echo.
echo KLART: alla 8 presentationsfiler finns under docs\presentationer.
echo Gor Commit och Push for att publicera pa GitHub Pages.
exit /b 0

:bygg
if not exist "presentationer\%~1.qmd" (
  echo FEL: Saknar presentationer\%~1.qmd
  exit /b 1
)
echo.
echo === Bygger %~1 ===
call :format "%~1" "revealjs" "html"
if errorlevel 1 exit /b 1
call :format "%~1" "pptx" "pptx"
if errorlevel 1 exit /b 1
exit /b 0

:format
echo Renderar %~1 till %~2 ...
REM 'call' ar viktigt om quarto i Windows anropar en .cmd-fil.
call quarto render "presentationer\%~1.qmd" --to %~2
if errorlevel 1 (
  echo FEL: Quarto kunde inte rendera %~1 till %~2.
  exit /b 1
)
if not exist "presentationer\%~1.%~3" (
  echo FEL: Hittar inte presentationer\%~1.%~3 efter rendering.
  exit /b 1
)
copy /Y "presentationer\%~1.%~3" "docs\presentationer\%~1.%~3" >nul
if errorlevel 1 (
  echo FEL: Kunde inte kopiera %~1.%~3 till docs\presentationer.
  exit /b 1
)
echo Publicerad: docs\presentationer\%~1.%~3
exit /b 0

:fel
echo.
echo BYGGET AVBROTS. Se felmeddelandet ovan. Ingen push behovs innan felet ar atgardat.
exit /b 1

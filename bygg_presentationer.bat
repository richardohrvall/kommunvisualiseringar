@echo off
setlocal
cd /d "%~dp0"

REM Bygg kurerade och kompletta presentationer fran projektets rot.
REM De kompletta presentationerna laser vilka figurer som faktiskt visas
REM i docs\kod\*.html och gor inga nya statistikhamtningar.
where quarto >nul 2>&1
if errorlevel 1 (
  echo FEL: Quarto finns inte i PATH. Kor fran RStudios terminal.
  exit /b 1
)

if not exist "docs\presentationer" mkdir "docs\presentationer"
if errorlevel 1 goto :fel

echo.
echo === Kontrollerar att webbplatsens 12 temasidor finns ===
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
echo === Publicerar 8 filer i docs\presentationer ===
for %%N in (cks_kommuner sveriges_290_kommuner cks_kommuner_alla sveriges_290_kommuner_alla) do (
  for %%E in (html pptx) do (
    if not exist "presentationer\%%N.%%E" (
      echo FEL: Saknar presentationer\%%N.%%E
      goto :fel
    )
    copy /Y "presentationer\%%N.%%E" "docs\presentationer\%%N.%%E" >nul
    if errorlevel 1 goto :fel
    echo Publicerad: %%N.%%E
  )
)

echo.
echo KLART! Alla 8 presentationer finns under docs\presentationer.
echo Kontrollera filstorlek och lankarna. Gor sedan Commit + Push.
exit /b 0

:bygg
echo.
echo === %~1: Reveal.js ===
quarto render "presentationer\%~1.qmd" --to revealjs
if errorlevel 1 exit /b 1
echo === %~1: PowerPoint ===
quarto render "presentationer\%~1.qmd" --to pptx
if errorlevel 1 exit /b 1
exit /b 0

:fel
echo.
echo FEL: Bygget avbrots. Las felmeddelandet ovan.
exit /b 1

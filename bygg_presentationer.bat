@echo off
setlocal

REM Kor alltid fran projektets rotmapp, oavsett varifran filen startas.
cd /d "%~dp0"

REM Kontrollera att Quarto finns.
where quarto >nul 2>&1
if errorlevel 1 (
    echo FEL: Quarto hittades inte. Kor filen fran RStudios terminal
    echo eller se till att Quarto finns i PATH.
    exit /b 1
)

REM Publiceringsmappen for GitHub Pages.
if not exist "docs\presentationer" mkdir "docs\presentationer"
if errorlevel 1 goto :error

echo.
echo === Renderar CKS: Reveal.js ===
quarto render "presentationer\cks_kommuner.qmd" --to revealjs
if errorlevel 1 goto :error

echo.
echo === Renderar CKS: PowerPoint ===
quarto render "presentationer\cks_kommuner.qmd" --to pptx
if errorlevel 1 goto :error

echo.
echo === Renderar Sveriges 290 kommuner: Reveal.js ===
quarto render "presentationer\sveriges_290_kommuner.qmd" --to revealjs
if errorlevel 1 goto :error

echo.
echo === Renderar Sveriges 290 kommuner: PowerPoint ===
quarto render "presentationer\sveriges_290_kommuner.qmd" --to pptx
if errorlevel 1 goto :error

echo.
echo === Kopierar presentationerna till docs/presentationer ===
for %%F in (
    cks_kommuner.html
    cks_kommuner.pptx
    sveriges_290_kommuner.html
    sveriges_290_kommuner.pptx
) do (
    if not exist "presentationer\%%F" (
        echo FEL: Hittar inte presentationer\%%F
        goto :error
    )
    copy /Y "presentationer\%%F" "docs\presentationer\%%F" >nul
    if errorlevel 1 goto :error
    echo Kopierad: %%F
)

echo.
echo KLART! Alla fyra presentationer finns i docs\presentationer\.
echo Kontrollera filerna och gor sedan Commit + Push i RStudio.
exit /b 0

:error
echo.
echo FEL: Bygget avbrots. Kontrollera felmeddelandet ovan.
exit /b 1

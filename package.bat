@echo off
rem Monta em dist\pixel_illustrations_complete\ a pasta para publicar no Workshop.
rem Copia so as 8 artes do autor: as do pacote original sao de terceiros.
setlocal
cd /d "%~dp0"
set SRC=mod\pixel_illustrations_complete
set DEST=dist\pixel_illustrations_complete
rem O uploader grava o id do item aqui; sem ele, a proxima publicacao criaria outro item.
if exist "%DEST%\mod.workshop_id" copy /y "%DEST%\mod.workshop_id" "%SRC%\" >nul
if exist "%DEST%" rmdir /s /q "%DEST%"
mkdir "%DEST%\BanPickIllust" || exit /b 1
for %%f in (mod.mod_info preview.png) do copy /y "%SRC%\%%f" "%DEST%\" >nul || exit /b 1
if exist "%SRC%\mod.workshop_id" copy /y "%SRC%\mod.workshop_id" "%DEST%\" >nul
for %%c in (clockmaker goblin gorgon mimic octopus_general scarecrow skeleton witch) do copy /y "%SRC%\BanPickIllust\%%c.png" "%DEST%\BanPickIllust\" >nul || exit /b 1
echo Pronto: "%~dp0%DEST%"

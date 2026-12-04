@echo off
setlocal

set "source=%~dp0models.yml"
set "agentDir=%USERPROFILE%\.omp\agent"
set "target=%agentDir%\models.yml"
set "replace="

if /i "%~1"=="-ReplaceModelsFile" set "replace=1"
if /i "%~1"=="/replace" set "replace=1"

if not exist "%source%" (
    echo Template file was not found:
    echo   %source%
    exit /b 1
)

if not exist "%agentDir%" (
    mkdir "%agentDir%"
    if errorlevel 1 exit /b 1
)

if exist "%target%" (
    if not defined replace goto :existing
    call :backup
    if errorlevel 1 exit /b 1
)

copy /y "%source%" "%target%" >nul
if errorlevel 1 exit /b 1

echo Installed the Strata provider config to:
echo   %target%
echo The project .omp/config.yml, .omp/AGENTS.md, and Qwen worker agent load when OMP starts from this repository.
exit /b 0

:existing
echo An OMP models.yml already exists at:
echo   %target%
echo.
echo To preserve its other provider entries, merge the strata130k provider from this repository's models.yml into that file.
echo To replace it and keep a backup, run: setup.bat -ReplaceModelsFile
exit /b 1

:backup
set "backup=%target%.bak"
set "number=1"
:nextBackup
if exist "%backup%" (
    set "backup=%target%.bak-%number%"
    set /a number+=1
    goto :nextBackup
)
copy /y "%target%" "%backup%" >nul
if errorlevel 1 exit /b 1
echo Backed up existing models.yml to:
echo   %backup%
exit /b 0

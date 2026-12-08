@echo off
chcp 65001 >nul
title Ckau Update
pushd "%~dp0" || exit /b 1
if not exist "..\..\RetroBat.exe" goto badpath

rem Отключить проверку сертификата, если загрузка падает: CURL_OPTS=--insecure
set "CURL_OPTS=--insecure"
set "SERVICE=Ckau-RetroBat-Update-Service.cmd"
set "CKAU_RAW=https://raw.githubusercontent.com/CkauNui/Ckau-RetroBat-Update/main"

del /q "%SERVICE%" >nul 2>&1
curl %CURL_OPTS% -f -L -O "%CKAU_RAW%/%SERVICE%?t=%RANDOM%%RANDOM%"
if errorlevel 1 goto nodownload
start "" /wait "%SERVICE%"
exit

:badpath
echo Поместите этот файл Ckau-RetroBat-Update.cmd в папку RetroBat\emulators\ckau\
pause
exit /b 1

:nodownload
echo Не удалось скачать файл. Проверьте подключение к интернету.
pause
exit /b 1

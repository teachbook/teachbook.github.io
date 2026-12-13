@echo off
chcp 65001 >nul
title Stop Game Server
echo Stopping local game server on port 8099 ...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":8099" ^| findstr "LISTENING"') do taskkill /PID %%a /F >nul 2>nul
echo Done.
timeout /t 2 >nul

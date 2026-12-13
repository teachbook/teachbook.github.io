@echo off
setlocal
chcp 65001 >nul
title Fireboy and Watergirl - Local Server
cd /d "%~dp0"
set PORT=8099
echo.
echo  Fireboy and Watergirl A-F   -   Offline Edition
echo  ================================================
echo  Starting local server on port %PORT% ...
echo  Keep the "FireboyServer" window open while playing.
echo.
where py >nul 2>nul
if %errorlevel%==0 goto USEPY
where python >nul 2>nul
if %errorlevel%==0 goto USEPYTHON
where node >nul 2>nul
if %errorlevel%==0 goto USENODE
echo  ERROR: Python or Node.js not found on this PC.
echo  Install Python from https://www.python.org then run again.
pause
exit /b 1

:USEPY
start "FireboyServer" /min py -m http.server %PORT% --bind 127.0.0.1
goto OPEN

:USEPYTHON
start "FireboyServer" /min python -m http.server %PORT% --bind 127.0.0.1
goto OPEN

:USENODE
start "FireboyServer" /min npx --yes serve -l %PORT% .
goto OPEN

:OPEN
timeout /t 3 >nul
start "" "http://127.0.0.1:%PORT%/index.html"
echo  Game opened in your browser. Enjoy!
echo.
exit /b 0

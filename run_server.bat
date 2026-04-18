@echo off
title AgriTech Project - Server
color 0A
cls
echo.
echo  =====================================================
echo    AgriTech Project-2 - Full Project Launcher
echo  =====================================================
echo.
echo  [1] Checking Python...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo  [ERROR] Python not found. Please install Python first.
    pause
    exit
)
echo  [OK] Python found.
echo.

echo  [2] Fetching your Network IP...
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr "IPv4 Address"') do set localip=%%a
set localip=%localip: =%

echo.
echo  =====================================================
echo   ALL PROJECT PAGES - copy any link into your browser
echo  =====================================================
echo.
echo   LOGIN PAGE        : http://localhost:5001/
echo   REGISTER PAGE     : http://localhost:5001/register
echo   FARMER HUB        : http://localhost:5001/farmer
echo   MARKET PLACE      : http://localhost:5001/main
echo   DISEASE DETECT    : http://localhost:5001/ai_disease.html
echo   SMART DASHBOARD   : http://localhost:5001/ai_smart_dashboard.html
echo.
echo   FROM MOBILE/TABLET (same WiFi):
echo   http://%localip%:5001/
echo.
echo  =====================================================
echo.

:: Wait 3 seconds for server to fully start before opening browser
echo  [3] Starting Server... please wait 5 seconds...
start /B python app.py

timeout /t 5 /nobreak >nul

:: Open Login Page in default browser
echo  [4] Opening Login Page in browser...
start http://localhost:5001/

echo.
echo  Server is running! Press Ctrl+C to stop.
echo.
pause

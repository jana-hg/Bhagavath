@echo off
echo Stopping servers...
taskkill /FI "WINDOWTITLE eq Django Backend" /T /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq Vite Frontend" /T /F >nul 2>&1
taskkill /F /IM "python.exe" /FI "MEMUSAGE gt 1" >nul 2>&1
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":5173 " 2^>nul') do taskkill /PID %%a /F >nul 2>&1
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":8000 " 2^>nul') do taskkill /PID %%a /F >nul 2>&1
echo Done. All servers stopped.
pause

@echo off
echo Starting Task Manager (Local Dev)...

start "Django Backend" cmd /k "cd /d D:\Personal\fddtask\backend && venv\Scripts\python manage.py runserver 8000"

timeout /t 3 /nobreak >nul

start "Vite Frontend" cmd /k "cd /d D:\Personal\fddtask\frontend && npm run dev"

timeout /t 4 /nobreak >nul

start http://localhost:5173

echo Both servers started. You can close this window.
exit

@echo off

start "Backend" cmd /k call backend_run.bat
start "Frontend" cmd /k call frontend_run.bat

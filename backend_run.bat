@echo off
cd /d C:\Users\saima\Desktop\claimwatch-ai
call venv\Scripts\activate
uvicorn backend.main:app --reload

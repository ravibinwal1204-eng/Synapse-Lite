@echo off
set PATH=%LOCALAPPDATA%\Programs\Ollama;C:\msys64\mingw64\bin;%PATH%
cd /d "%~dp0"
echo Starting Synapse at http://localhost:8080
echo Ensure Ollama is running (system tray or: ollama serve)
start "" db.exe
timeout /t 2 /nobreak >nul
start http://localhost:8080

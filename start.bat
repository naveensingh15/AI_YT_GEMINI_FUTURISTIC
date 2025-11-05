@echo off
title YouTube_Gemini_Futuristic
echo Starting YouTube + Gemini (Futuristic UI)...

where python >nul 2>nul
IF %ERRORLEVEL% NEQ 0 (
  echo Python not found. Install Python 3.8+.
  pause
  exit /b
)

IF NOT EXIST "venv" (
  python -m venv venv
)

call venv\Scripts\activate.bat
pip install --upgrade pip
pip install -r requirements.txt

IF NOT EXIST "backend\.env" (
  echo Creating backend\.env with placeholders...
  echo GEMINI_API_KEY=your_gemini_api_key_here> backend\.env
  echo YOUTUBE_API_KEY=your_youtube_api_key_here>> backend\.env
  echo Please edit backend\.env and add your real keys.
  pause
  exit /b
)

cd backend
uvicorn server:app --reload

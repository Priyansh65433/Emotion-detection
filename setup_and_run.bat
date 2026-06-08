@echo off
title Emotion Detection Setup
color 0A

echo ================================================
echo        Emotion Detection - Auto Setup
echo ================================================
echo.

echo [1/5] Checking Python...
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed!
    pause
    exit
)
echo Python found!
echo.

echo [2/5] Creating virtual environment...
if exist emotion_env (
    echo Already exists, skipping...
) else (
    python -m venv emotion_env
)
echo.

echo [3/5] Installing packages...
call emotion_env\Scripts\activate.bat
pip install numpy opencv-python tensorflow matplotlib --quiet
echo Done!
echo.

echo [4/5] Checking for model.h5...
if not exist src\model.h5 (
    echo ERROR: model.h5 not found in src folder!
    echo Download from: https://drive.google.com/file/d/1FUn0XNOzf-nQV7QjbBPA6-8GLoHNNgv-/view
    pause
    exit
)
echo model.h5 found!
echo.

echo [5/5] Launching...
cd src
python emotions.py --mode display
pause
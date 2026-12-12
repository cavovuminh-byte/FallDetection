@echo off
cd /d "%~dp0"
where py >nul 2>&1
if errorlevel 1 (
    echo Khong tim thay Python Launcher. Hay cai Python 3.14 x64 va chon Python Launcher.
    pause
    exit /b 1
)

set "PYTHON_VERSION="
for %%V in (3.14 3.13 3.12) do (
    py -%%V -c "import struct,sys; raise SystemExit(0 if sys.version_info >= (3,12) and struct.calcsize('P') == 8 else 1)" >nul 2>&1
    if not errorlevel 1 if not defined PYTHON_VERSION set "PYTHON_VERSION=%%V"
)
if not defined PYTHON_VERSION (
    echo Khong tim thay Python 3.12, 3.13 hoac 3.14 ban 64-bit.
    echo Hay cai Python 3.14 x64 tu https://www.python.org/downloads/ va chon Python Launcher.
    pause
    exit /b 1
)

if not exist "venv\Scripts\python.exe" (
    echo Dang tao moi truong Python lan dau...
    py -%PYTHON_VERSION% -m venv venv
    if errorlevel 1 (
        echo Tao venv that bai. Kiem tra Python 3.14 x64 da duoc cai chua.
        pause
        exit /b 1
    )
)

"venv\Scripts\python.exe" -c "import cv2, torch, ultralytics, serial; from PIL import Image" >nul 2>&1
if errorlevel 1 (
    echo Dang cai thu vien, co the mat vai phut trong lan chay dau...
    "venv\Scripts\python.exe" -m pip install -r requirements.txt
    if errorlevel 1 (
        echo Cai thu vien that bai. Kiem tra Internet va thu chay lai run_app.bat.
        pause
        exit /b 1
    )
)

if not exist "venv\Scripts\pythonw.exe" (
    echo Khong tim thay pythonw. Hay cai Python kem Tcl/Tk, sau do thu lai.
    pause
    exit /b 1
)

start "" "%~dp0venv\Scripts\pythonw.exe" "%~dp0python_app\gui.py"

@echo off
chcp 65001 >nul
title Build EXE
echo.
echo  ================================
echo   Bot -> EXE (PyInstaller)
echo  ================================
echo.

python -m pip install --upgrade pip
python -m pip install requests pillow pycryptodome psutil opencv-python pyinstaller

echo.
echo  Derleniyor...
pyinstaller --onefile --noconsole --name SysUpdate bot.py

echo.
if exist dist\SysUpdate.exe (
    echo  TAMAM: dist\SysUpdate.exe
) else (
    echo  HATA: dist\SysUpdate.exe olusmadi
)
pause

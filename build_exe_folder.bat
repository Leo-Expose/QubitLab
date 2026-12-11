@echo off
cd /d "%~dp0"
python -c "import numpy, matplotlib, PyInstaller" >nul 2>&1
if errorlevel 1 (
    echo Installing build requirements ^(one-time^)...
    python -m pip install --disable-pip-version-check --prefer-binary numpy matplotlib pyinstaller
)
if not exist qubitlab.ico (
    echo Creating icon...
    python -m pip install --disable-pip-version-check --prefer-binary pillow
    python make_icon.py
)
echo Building QubitLab.exe ...
python -m PyInstaller --noconfirm --onedir --windowed --name QubitLab --icon qubitlab.ico --add-data "qubitlab.ico;." --hidden-import multipartite --hidden-import verifier --hidden-import verify_results qubit_lab.py
echo.
echo Done. Your app is at: dist\QubitLab\QubitLab.exe  (keep the whole folder together)
pause

@echo off
echo ========================================
echo   SportHub - Installation Script
echo ========================================
echo.

echo [1/4] Installing Backend Dependencies...
cd backend
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Backend installation failed!
    pause
    exit /b 1
)
cd ..

echo.
echo [2/4] Installing Frontend Dependencies...
cd frontend
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Frontend installation failed!
    pause
    exit /b 1
)
cd ..

echo.
echo [3/4] Checking Environment Files...
if not exist "backend\.env" (
    echo Creating backend .env file...
    copy "backend\.env.example" "backend\.env"
)

if not exist "frontend\.env" (
    echo Creating frontend .env file...
    copy "frontend\.env.example" "frontend\.env"
)

echo.
echo [4/4] Installation Complete!
echo.
echo ========================================
echo   Next Steps:
echo ========================================
echo 1. Update backend\.env with your MongoDB URI
echo 2. Start MongoDB (if using local)
echo 3. Run: start-dev.bat
echo.
echo For detailed instructions, see QUICKSTART.md
echo ========================================
pause

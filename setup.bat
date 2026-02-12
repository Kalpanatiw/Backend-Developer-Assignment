@echo off
REM Backend Developer Assignment - Local Setup Script

echo.
echo ====================================================
echo   Backend Developer Assignment - Local Setup
echo ====================================================
echo.

REM Check Node.js
echo [1/5] Checking Node.js installation...
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js not found! Please install from https://nodejs.org/
    pause
    exit /b 1
)
echo ✅ Node.js found

REM Check npm
echo [2/5] Checking npm...
npm --version >nul 2>&1
if errorlevel 1 (
    echo ❌ npm not found!
    pause
    exit /b 1
)
echo ✅ npm found

REM Install backend dependencies
echo [3/5] Installing backend dependencies...
cd backend
npm install >nul 2>&1
if errorlevel 1 (
    echo ❌ Backend installation failed
    pause
    exit /b 1
)
echo ✅ Backend dependencies installed
cd ..

REM Install frontend dependencies
echo [4/5] Installing frontend dependencies...
cd frontend
npm install >nul 2>&1
if errorlevel 1 (
    echo ❌ Frontend installation failed
    pause
    exit /b 1
)
echo ✅ Frontend dependencies installed
cd ..

REM Create .env file
echo [5/5] Setting up environment...
if not exist backend\.env (
    echo Creating backend/.env file...
    (
        echo MONGODB_URI=mongodb+srv://YOUR_USERNAME:YOUR_PASSWORD@YOUR_CLUSTER.mongodb.net/backend_assignment?retryWrites=true^&w=majority
        echo JWT_SECRET=your_super_secret_jwt_key_for_testing
        echo JWT_EXPIRY=7d
        echo NODE_ENV=development
        echo PORT=5000
        echo CORS_ORIGIN=http://localhost:3000
    ) > backend\.env
    echo ✅ Created backend/.env - EDIT WITH YOUR MONGODB CREDENTIALS
) else (
    echo ✅ backend/.env already exists
)

echo.
echo ====================================================
echo   ✅ Setup Complete!
echo ====================================================
echo.
echo 📋 NEXT STEPS:
echo.
echo 1. Create MongoDB Atlas Account (FREE):
echo    - Go to: https://www.mongodb.com/cloud/atlas
echo    - Sign up and create a free M0 cluster
echo    - Create a database user with username & password
echo    - Get connection string
echo.
echo 2. Update backend/.env file:
echo    - Edit: backend\.env
echo    - Replace YOUR_USERNAME, YOUR_PASSWORD, YOUR_CLUSTER
echo    - Example: mongodb+srv://myuser:mypass@cluster0.xxxxx.mongodb.net/...
echo.
echo 3. Start Backend (Terminal 1):
echo    cd backend
echo    npm start
echo.
echo 4. Start Frontend (Terminal 2):
echo    cd frontend
echo    npm start
echo.
echo 5. Open Application:
echo    - Frontend: http://localhost:3000
echo    - API Docs: http://localhost:5000/api-docs
echo    - Health Check: http://localhost:5000/api/v1/health
echo.
echo 📚 Documentation:
echo    - LOCALHOST_SETUP.md - Detailed setup guide
echo    - QUICKSTART.md - 5-minute quick start
echo    - API_EXAMPLES.md - Code examples
echo.
pause

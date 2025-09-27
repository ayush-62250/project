@echo off
echo Starting Secure Finance Manager Development Environment...
echo.

echo Installing root dependencies...
call npm install

echo.
echo Installing client dependencies...
cd client
call npm install

echo.
echo Installing server dependencies...
cd ..
call npm install

echo.
echo Starting development servers...
echo Backend will run on http://localhost:5000
echo Frontend will run on http://localhost:3000
echo.

start "Backend Server" cmd /k "npm run server"
timeout /t 3 /nobreak >nul
start "Frontend Server" cmd /k "cd client && npm start"

echo.
echo Development servers are starting...
echo Please wait for both servers to fully load.
echo.
pause

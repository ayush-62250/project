#!/bin/bash

echo "Starting Secure Finance Manager Development Environment..."
echo

echo "Installing root dependencies..."
npm install

echo
echo "Installing client dependencies..."
cd client
npm install

echo
echo "Installing server dependencies..."
cd ..
npm install

echo
echo "Starting development servers..."
echo "Backend will run on http://localhost:5000"
echo "Frontend will run on http://localhost:3000"
echo

# Start backend in background
npm run server &
BACKEND_PID=$!

# Wait a moment for backend to start
sleep 3

# Start frontend
cd client
npm start &
FRONTEND_PID=$!

echo
echo "Development servers are starting..."
echo "Backend PID: $BACKEND_PID"
echo "Frontend PID: $FRONTEND_PID"
echo "Please wait for both servers to fully load."
echo

# Wait for user input to stop
read -p "Press Enter to stop all servers..."

# Kill both processes
kill $BACKEND_PID $FRONTEND_PID 2>/dev/null
echo "Servers stopped."

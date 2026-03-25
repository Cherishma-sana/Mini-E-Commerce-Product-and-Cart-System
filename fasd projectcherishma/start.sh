#!/bin/bash

# E-Commerce Application Quick Start - Mac/Linux
# This script starts both Backend and Frontend

echo ""
echo "============================================"
echo "   E-Commerce Application Quick Start"
echo "============================================"
echo ""
echo "This script will start:"
echo "   1. MySQL Server (if installed)"
echo "   2. Spring Boot Backend (Port 8080)"
echo "   3. React Frontend (Port 3000)"
echo ""

# Check and start MySQL (macOS with Homebrew)
if command -v brew &> /dev/null; then
    echo "Checking MySQL Server..."
    if brew services list | grep -q "mysql.*started"; then
        echo "MySQL is already running"
    else
        echo "Starting MySQL..."
        brew services start mysql
        echo "MySQL started successfully"
        sleep 2
    fi
fi

# For Linux
if [ -f /etc/os-release ]; then
    . /etc/os-release
    if [ "$ID" = "ubuntu" ] || [ "$ID" = "debian" ]; then
        echo "Checking MySQL Server..."
        if systemctl is-active --quiet mysql; then
            echo "MySQL is already running"
        else
            echo "Starting MySQL..."
            sudo systemctl start mysql
            echo "MySQL started successfully"
            sleep 2
        fi
    fi
fi

echo ""
echo "============================================"
echo "Starting Backend (Spring Boot)..."
echo "============================================"
echo ""

cd Backend
mvn spring-boot:run &
BACKEND_PID=$!

echo "Waiting for Backend to start..."
sleep 5

echo ""
echo "============================================"
echo "Starting Frontend (React)..."
echo "============================================"
echo ""

cd ../Frontend
npm install
npm run dev &
FRONTEND_PID=$!

echo ""
echo "============================================"
echo "Services Starting Up!"
echo "============================================"
echo ""
echo "Backend: http://localhost:8080/api"
echo "Frontend: http://localhost:3000"
echo ""
echo "Press Ctrl+C to stop all services"
echo ""

# Wait for both processes
wait $BACKEND_PID $FRONTEND_PID

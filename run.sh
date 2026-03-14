#!/bin/bash

echo "Starting Ride Share setup (React + FastAPI)..."

# Ensure venv exists
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
fi

# Activate venv
source venv/bin/activate

# Install backend Python dependencies
echo "Installing backend dependencies..."
pip install -r requirements.txt > /dev/null

# Install frontend Node dependencies
echo "Installing frontend dependencies..."
cd frontend
npm install > /dev/null
cd ..

# Start backend server in the background
echo "Starting FastAPI Backend..."
uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload &

# Start frontend dev server
echo "Starting React Frontend..."
cd frontend
npm run dev

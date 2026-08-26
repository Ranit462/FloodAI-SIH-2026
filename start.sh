#!/bin/bash
echo "=============================================================================="
echo "      JalPrahari AI (जल प्रहरी) - Smart India Hackathon 2026 Prototype"
echo " AI/ML-Based Heavy Rainfall Early Warning & Inundation Prediction System"
echo "=============================================================================="
echo ""

# Start backend
echo "[1/2] Starting FastAPI Backend on http://127.0.0.1:8000 ..."
(cd backend && python3 run.py) &
BACKEND_PID=$!

# Start frontend
echo "[2/2] Starting React GIS Frontend on http://localhost:5173 ..."
(cd frontend && npm run dev) &
FRONTEND_PID=$!

echo ""
echo "JalPrahari AI is running:"
echo " - Web Interface: http://localhost:5173"
echo " - Backend Swagger API: http://127.0.0.1:8000/docs"
echo ""
echo "Press Ctrl+C to terminate both servers."

trap "kill $BACKEND_PID $FRONTEND_PID; exit" SIGINT SIGTERM
wait

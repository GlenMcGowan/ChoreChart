#!/bin/bash
# ChoreChart macOS/Linux One-Click Startup Script

echo "======================================================"
echo "   Starting ChoreChart Local Server on Port 8000...   "
echo "======================================================"
echo "   Opening application in browser..."

# Open default browser based on OS
if [ "$(uname)" == "Darwin" ]; then
    open "http://localhost:8000"
elif [ "$(expr substr $(uname -s) 1 5)" == "Linux" ]; then
    xdg-open "http://localhost:8000" 2>/dev/null || echo "Please open http://localhost:8000 in your browser."
fi

# Run python HTTP server
python3 -m http.server 8000

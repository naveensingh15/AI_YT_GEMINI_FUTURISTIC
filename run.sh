#!/bin/bash
if ! command -v python3 &> /dev/null; then
  echo "Install Python 3.8+"
  exit 1
fi
if [ ! -d "venv" ]; then
  python3 -m venv venv
fi
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
if [ ! -f "backend/.env" ]; then
  cat > backend/.env <<EOL
GEMINI_API_KEY=your_gemini_api_key_here
YOUTUBE_API_KEY=your_youtube_api_key_here
EOL
  echo "Created backend/.env. Edit it and add your keys."
  exit 1
fi
cd backend
uvicorn server:app --reload

# YouTube + Gemini Moderation (Futuristic UI)
Light, futuristic UI to analyze YouTube comments using Google Gemini.

## Setup
1. Install:
   pip install -r requirements.txt
2. Add keys to backend/.env:
   GEMINI_API_KEY=...
   YOUTUBE_API_KEY=...
3. Run server:
   cd backend
   uvicorn server:app --reload
4. Open frontend/index.html in browser.

## Notes
- Gemini SDK usage may vary; adapt `youtube_moderator_gemini.py` to your SDK version.
- YouTube API requires valid API key with commentThreads access.

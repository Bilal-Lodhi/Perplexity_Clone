# perplexity\_clone

A Perplexity-like AI-powered search \& Q\&A app built with Flutter (frontend) and FastAPI (backend).

🚀 Features
Real-time search with WebSockets
Markdown rendering with code block styling
Skeleton + shimmer loading animation
Works on Web and Android
Ranks results using sentence-transformers
Supports Gemini API and Tavily Search API
Optional Google Cloud Storage integration

📂 Project Structure

/lib                   # Flutter frontend
/server                # FastAPI backend
🔧 Setup

1️⃣ Clone the repository

git clone https://github.com/Bilal-Lodhi/Perplexity\_Clone
cd perplexity-clone

2️⃣ Configure .env

Create a .env file inside the server folder:
.env

TAVILY\_API\_KEY=your\_tavily\_key\_here
GEMINI\_API\_KEY=your\_gemini\_key\_here
MODEL\_PATH=C:\\path\\to\\sentence-transformer\\model

✅ Make sure .env is listed in .gitignore before committing.

3️⃣ Install dependencies
Backend (FastAPI)

pip install -r requirements.txt
Example requirements.txt:

```
txt
fastapi
uvicorn
websockets
python-dotenv
sentence-transformers
google-generativeai
tavily-python
google-cloud-storage
```

Frontend (Flutter)
flutter pub get

Example pubspec.yaml dependencies:```yaml
version: 1.0.0+1

environment:
sdk: ^3.8.0

dependencies:
flutter:
sdk: flutter
cupertino_icons: ^1.0.8
google_fonts: ^6.2.1
web_socket_client: ^0.2.1
markdown: ^7.3.0
flutter_markdown: ^0.6.18+3
skeletonizer: ^2.1.0+1
shimmer: ^3.0.0

dev_dependencies:
flutter_test:
sdk: flutter
```

4️⃣ Run the server

cd server
fastapi dev main.py

5️⃣ WebSocket configuration

In chat\_web\_service.dart:
// For Web:
\_socket = WebSocket(Uri.parse("ws://localhost:8000/ws/chat"));

// For Android (emulator):
\_socket = WebSocket(Uri.parse("ws://10.0.2.2:8000/ws/chat"));

6️⃣ Run the Flutter app

For Web:
flutter run -d chrome

For Android:
flutter run -d android

📌 Notes

The backend uses cosine similarity with a sentence-transformers model for ranking.
.env must be correctly set up before running.
Use the correct WebSocket URL depending on your platform.
Android emulator uses 10.0.2.2 to access your machine’s localhost.
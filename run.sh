#!/usr/bin/env bash

# 1. Mental Health Chatbot - Backend
foot --title="Mental Health - Backend" bash -c '
cd mental-health-chatbot &&
source .venv/bin/activate &&
cd backend &&
python -m uvicorn main:app --reload --port 8001;
exec bash
' &

# 2. Mental Health Chatbot - Frontend
foot --title="Mental Health - Frontend" bash -c '
cd mental-health-chatbot/frontend &&
npm run dev -- --host 0.0.0.0;
exec bash
' &

# 3. Mindfull Pro - Backend
foot --title="Mindfull Pro - Backend" bash -c '
cd "mindfull pro/backend" &&
npm run dev;
exec bash
' &

# 4. Mindfull Pro - Frontend
foot --title="Mindfull Pro - Frontend" bash -c '
cd "mindfull pro/frontend" &&
npm run dev;
exec bash
' &

# Wait for the 4 foot terminal processes to spawn, then give servers time to start
sleep 4

URL="http://localhost:5174/"

# Poll until port 5174 responds (up to ~30 seconds)
for _ in $(seq 1 30); do
  if curl -s -o /dev/null "$URL"; then
    break
  fi
  sleep 1
done

if command -v xdg-open >/dev/null 2>&1; then
  nohup xdg-open "$URL" >/dev/null 2>&1 &
elif command -v gio >/dev/null 2>&1; then
  nohup gio open "$URL" >/dev/null 2>&1 &
fi

wait

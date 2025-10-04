#!/bin/bash
echo "🚀 Starting lightweight Cuberite server on Railway..."
echo "🔌 Auto-tunnel enabled with Playit.gg."

# Launch Cuberite in the background
./Cuberite/Cuberite &

# Give server time to initialize
sleep 3

# Check for Playit token
if [ -z "$PLAYIT_TOKEN" ]; then
  echo "⚠️ PLAYIT_TOKEN not set! Add it in Railway → Variables."
  exit 1
fi

# Run Playit tunnel
./playit $PLAYIT_TOKEN

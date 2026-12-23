#!/usr/bin/env bash
set -euo pipefail

# Allow non-interactive shells sourcing ~/.bashrc to inherit PATH/env updates
sed -i '/case \$- in/,/esac/d' "$HOME/.bashrc" 2>/dev/null || true

# 1. FFmpeg & FFprobe
if ! command -v ffmpeg >/dev/null 2>&1 || ! command -v ffprobe >/dev/null 2>&1; then
  sudo DEBIAN_FRONTEND=noninteractive apt-get update -qq
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq ffmpeg
fi

# 2. Hyperframes CLI, headless browser, and core skills
if ! command -v hyperframes >/dev/null 2>&1; then
  npm install -g hyperframes
fi
hyperframes browser ensure
hyperframes skills update

# 3. Whisper (CPU-only PyTorch + openai-whisper + faster-whisper) & 4. EdgeTTS
if ! python3 -c "import torch" >/dev/null 2>&1; then
  pip3 install --no-input -q --index-url https://download.pytorch.org/whl/cpu torch
fi
pip3 install --no-input -q edge-tts faster-whisper openai-whisper

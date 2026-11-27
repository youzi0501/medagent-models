#!/usr/bin/env bash
# fetch-models.sh — 从 ModelScope 下载医学模型 GGUF（约 7.2 GB，断点续传）
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p models
cd models

fetch() { # $1=url $2=file
  if [[ -s "$2" ]]; then echo "[skip] $2 已存在"; return; fi
  echo "[get ] $2"
  curl -L -C - --retry 5 --retry-delay 3 -o "$2.part" "$1" && mv "$2.part" "$2"
}

MS=https://modelscope.cn/models

fetch "$MS/unsloth/MedGemma-4B-it-GGUF/resolve/master/medgemma-4b-it-Q4_K_M.gguf" \
      medgemma-4b-it-Q4_K_M.gguf
fetch "https://modelscope.cn/api/v1/models/unsloth/MedGemma-4B-it-GGUF/repo?FilePath=mmproj-F16.gguf" \
      mmproj-F16.gguf
fetch "$MS/qwen/Qwen2.5-7B-Instruct-GGUF/resolve/master/qwen2.5-7b-instruct-q3_k_m.gguf" \
      qwen2.5-7b-instruct-q3_k_m.gguf

echo "[done] 下载完成："
ls -lh *.gguf

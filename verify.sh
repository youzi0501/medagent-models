#!/usr/bin/env bash
# verify.sh — 部署验收：两条冒烟（文本总结 + 医学影像视觉）
set -euo pipefail
PORT="${OLLAMA_PORT:-11434}"

echo "[1/2] 总结模型 qwen2.5-med："
curl -s "http://127.0.0.1:$PORT/api/chat" -d '{
  "model": "qwen2.5-med",
  "messages": [{"role":"user","content":"用一句话总结：腔隙性脑梗死是穿支小动脉闭塞引起的小灶性缺血。"}],
  "stream": false}' | sed 's/.*"content":"//;s/".*//' | head -c 200
echo; echo

echo "[2/2] 医学模型 medgemma（文本通道冒烟，视觉通道由工作台上传图像触发）："
curl -s "http://127.0.0.1:$PORT/api/chat" -d '{
  "model": "medgemma",
  "messages": [{"role":"user","content":"胸部CT读片时肺窗与纵隔窗各自的窗宽窗位是多少？"}],
  "stream": false}' | sed 's/.*"content":"//;s/".*//' | head -c 200
echo; echo
ollama list
echo "[done] 若两条均有中文回复且 ollama list 显示两个模型即验收通过。"

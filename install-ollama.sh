#!/usr/bin/env bash
# install-ollama.sh — 服务器安装 Ollama（国内源优先，失败回落官方）
set -euo pipefail

if command -v ollama >/dev/null 2>&1; then
  echo "[ok] Ollama 已安装: $(ollama --version 2>/dev/null || true)"
  exit 0
fi

echo "[1/2] 安装 Ollama…"
# 优先官方脚本（校园网/CERNET 通常可达）；失败换 ghfast 镜像前缀
if curl -fsSL https://ollama.com/install.sh | sh; then
  :
else
  echo "[warn] 官方脚本失败，尝试镜像…"
  curl -fsSL https://ollama.com/install.sh | sed 's#https://ollama.com/download#https://ghfast.top/https://github.com/ollama/ollama/releases/latest/download#' | sh
fi

echo "[2/2] 配置服务监听（供工作台远程调用 0.0.0.0:11434）…"
sudo mkdir -p /etc/systemd/system/ollama.service.d
sudo tee /etc/systemd/system/ollama.service.d/override.conf >/dev/null <<'EOF'
[Service]
Environment="OLLAMA_HOST=0.0.0.0:11434"
Environment="OLLAMA_KEEP_ALIVE=24h"
EOF
sudo systemctl daemon-reload
sudo systemctl enable --now ollama
sleep 2
ollama --version && echo "[done] Ollama 就绪：http://$(hostname -I | awk '{print $1}'):11434"

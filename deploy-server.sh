#!/usr/bin/env bash
# deploy-server.sh — 实验室服务器一键部署医学大模型
# 用法：bash deploy-server.sh          （交互式 sudo 需密码时按提示输入）
#       MODEL_DIR=/data/medmodels bash deploy-server.sh   （模型放大数据盘）
set -euo pipefail
cd "$(dirname "$0")"
MODEL_DIR="${MODEL_DIR:-$PWD}"

echo "==== 医学智能体工作台 · 服务器部署 ===="
echo "主机: $(hostname)  $(hostname -I 2>/dev/null | awk '{print $1}')"
echo "磁盘:"; df -h | grep -vE 'tmpfs|udev' | head -8 || true
echo "GPU:";  nvidia-smi --query-gpu=name,memory.total --format=csv 2>/dev/null || echo "  （无 GPU，走 CPU 推理，MedGemma-Q4 仍可用）"

# 1) Ollama
bash ./install-ollama.sh

# 2) 模型权重（大文件建议放数据盘：MODEL_DIR=/data/medmodels）
bash ./fetch-models.sh

# 3) 注册模型（在权重目录内执行 Modelfile 的相对引用）
cd models
ollama create medgemma    -f ../Modelfile.medgemma
ollama create qwen2.5-med -f ../Modelfile.qwen
cd ..

# 4) 冒烟验收
bash ./verify.sh

echo
echo "==== 部署完成 ===="
echo "工作台接入方式：模型配置 → 服务商预设「实验室服务器 Ollama」"
echo "  接口地址: http://$(hostname -I | awk '{print $1}'):11434/v1"
echo "  医学模型: medgemma    总结模型: qwen2.5-med"

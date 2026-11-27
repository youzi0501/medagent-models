# medagent-models — 医学大模型部署套件

医学智能体桌面工作台的**服务器侧模型底座**：开源医学大模型（4–7 GB 档）
的选型文档、Ollama 部署脚本与验收工具。

## 快速开始（服务器上）

```bash
bash deploy-server.sh        # 一键：装 Ollama → 下载模型 → 建模 → 冒烟
```

## 内容

- `models.md` — **医学模型来源与选型**（Hulu-Med / MedGemma / Lingshu /
  HuatuoGPT / LLaVA-Med / HealthGPT / BiMediX2 / RadFM 全量对比 + 选型）
- `deploy-server.sh` — 一键部署
- `install-ollama.sh` / `fetch-models.sh` / `verify.sh` — 分步脚本
- `Modelfile.medgemma` / `Modelfile.qwen` — 模型定义（含放射科系统提示词）
- `SERVER.md` — 服务器手册（地址、八盘挂载、验收清单）

## 选型摘要

| 用途 | 模型 | 量化 | 大小 |
|---|---|---|---|
| 医学影像诊断/所见 | MedGemma-4B-it | Q4_K_M + mmproj | ≈3.3 GB |
| 报告整理/总结 | Qwen2.5-7B-Instruct | Q3_K_M | ≈3.8 GB |

仅教学演示使用，不构成临床依据。

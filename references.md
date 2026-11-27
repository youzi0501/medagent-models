# 医学大模型参考资料（论文 · 模型构建 · 机器学习）

> 本清单配合 [models.md](models.md) 使用：models.md 讲"选哪个、怎么部署"，
> 本文列出"依据是什么、去哪里读"。所有链接均于 2026-11-28 核实可达。

## 一、已接入模型（必读）

### MedGemma-4B-it —— 主医学模型（影像理解 + 报告生成）

| 资料 | 链接 |
|---|---|
| 技术报告（论文） | <https://arxiv.org/abs/2507.05201> |
| 论文全文 HTML | <https://arxiv.org/html/2507.05201> |
| 官方模型卡（Google Health AI） | <https://developers.google.com/health-ai-developer-foundations/medgemma/model-card> |
| HuggingFace 权重页 | <https://huggingface.co/google/medgemma-4b-it> |
| 本项目实际下载源（ModelScope GGUF） | <https://modelscope.cn/models/unsloth/MedGemma-4B-it-GGUF> |
| 底座模型 Gemma 3 技术报告 | <https://arxiv.org/abs/2503.19786> |
| **新一代 MedGemma 1.5（原生 CT/MRI 三维体数据）** | <https://arxiv.org/abs/2604.05081> |

### Qwen2.5-7B-Instruct —— 总结模型（报告整理/质控/摘要）

| 资料 | 链接 |
|---|---|
| 技术报告（论文） | <https://arxiv.org/abs/2412.15115> |
| 官方博客 | <https://qwenlm.github.io/blog/qwen2.5/> |
| HuggingFace 权重页 | <https://huggingface.co/Qwen/Qwen2.5-7B-Instruct> |
| ModelScope GGUF（本项目下载源） | <https://modelscope.cn/models/qwen/Qwen2.5-7B-Instruct-GGUF> |

## 二、候选模型：论文与代码（选型对比依据）

| 模型 | 论文 | 代码/权重 |
|---|---|---|
| Hulu-Med 葫芦（浙大 ZJUI-AI4H） | <https://arxiv.org/abs/2510.08668> | <https://github.com/ZJUI-AI4H/Hulu-Med> |
| Lingshu 灵枢（阿里达摩院，Qwen2.5-VL 底座） | <https://arxiv.org/abs/2506.07044> | 项目页 <https://alibaba-damo-academy.github.io/lingshu> |
| HuatuoGPT-Vision（港中深+华为，34B） | <https://arxiv.org/abs/2406.10280> | <https://github.com/FreedomIntelligence/HuatuoGPT-Vision> |
| HuatuoGPT-II（港中深，一阶段医学适配） | <https://arxiv.org/abs/2311.09725> | <https://github.com/FreedomIntelligence/HuatuoGPT-II> |
| LLaVA-Med（微软，生物医学视觉指令微调） | <https://arxiv.org/abs/2306.00890> | <https://github.com/microsoft/LLaVA-Med> |
| HealthGPT（浙大，ICML 2025 Spotlight，理解+生成统一） | <https://arxiv.org/abs/2502.09838> | <https://github.com/DCDmllm/HealthGPT> |
| BiMediX2（MBZUAI，阿英双语 8B 多模态） | <https://arxiv.org/abs/2412.07769> | <https://huggingface.co/MBZUAI/BiMediX2-8B> |
| RadFM（上交+哈佛，2D/3D 放射基础模型） | <https://arxiv.org/abs/2308.02477> | <https://github.com/chaoyi-wu/RadFM> |

## 三、模型构建与机器学习基础（按学习顺序）

| 主题 | 资料 | 链接 |
|---|---|---|
| Transformer 架构（一切大模型的起点） | Attention Is All You Need, 2017 | <https://arxiv.org/abs/1706.03762> |
| 视觉 Transformer（影像编码器的来源） | ViT, 2020 | <https://arxiv.org/abs/2010.11929> |
| 指令微调 + RLHF（"对话模型"如何炼成） | InstructGPT, 2022 | <https://arxiv.org/abs/2203.02155> |
| 视觉指令微调（医学 VLM 的通用范式，LLaVA-Med/Hulu-Med 均基于此） | LLaVA, 2023 | <https://arxiv.org/abs/2304.08485> |
| 低成本微调 LoRA（HealthGPT 的 H-LoRA 即其变体） | LoRA, 2021 | <https://arxiv.org/abs/2106.09685> |
| GGUF 量化与本地推理（本项目部署格式） | llama.cpp | <https://github.com/ggml-org/llama.cpp> |
| Ollama 模型运行时（服务器上托管两个模型） | Ollama 文档 | <https://ollama.com/blog/vision> |

## 四、医学多模态数据集与评测

| 数据集/工具 | 用途 | 链接 |
|---|---|---|
| VQA-RAD（放射学 VQA） | 影像问答评测 | <https://huggingface.co/datasets/flaviagiammarino/vqa-rad> |
| SLAKE（语义标注胸部/腹部 VQA） | 影像问答评测 | <https://med-vqa.com/slake/> |
| PathVQA（病理 VQA） | 影像问答评测 | <https://huggingface.co/datasets/flaviagiammarino/path-vqa> |
| PMC-VQA（大规模医学图文对） | 预训练数据 | <https://arxiv.org/abs/2305.10415> |
| MIMIC-CXR（胸部 X 光报告库） | 报告生成评测 | <https://physionet.org/content/mimic-cxr/2.0.0/> |
| MedEvalKit（达摩院统一医学评测框架） | 16 项基准一键评测 | <https://github.com/alibaba-damo-academy/MedEvalKit> |

## 五、本项目相关阅读建议

1. **快速理解主模型**：MedGemma 技术报告 §方法 + Gemma 3 报告 §多模态；
2. **理解"为什么这样部署"**：llama.cpp README（GGUF/量化）+ Ollama 视觉模型博客；
3. **课程报告引用建议**：Transformer → LLaVA → MedGemma → Qwen2.5 五篇主线，
   配合 models.md 的选型表即可支撑"模型构建"与"机器学习"章节的论述。

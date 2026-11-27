# 医学大模型来源与选型（medagent-models）

> 本文档是《医学智能体桌面工作台》的医学模型底座说明：覆盖当前主流、
> **权重可公开下载**的医学影像多模态/医学文本大模型，给出大小、许可、
> 获取渠道与本项目最终选型。所有模型均部署在实验室服务器
> （Ollama，GGUF 量化），桌面工作台通过 OpenAI 兼容接口调用。

## 一、候选模型总览（权重均可下载）

| 模型 | 机构 | 规模 | 量化后大小（Q4） | 影像能力 | 许可 | 来源 |
|---|---|---|---|---|---|---|
| **MedGemma 4B-it** ✅采用 | Google Health AI | 4B | ≈2.5 GB(+投影0.85) | 放射影像+皮肤镜+文本，Gemma-3 底座 | Health AI TOS | ModelScope `unsloth/MedGemma-4B-it-GGUF` |
| Hulu-Med 葫芦 | 浙大 ZJUI-AI4H | 4B/7B/14B/30B | 7B≈4.7 GB | CXR/CT VQA，LLaVA 结构 | Apache-2.0(部分) | HF `ZJUI-AI4H/Hulu-Med`（hf-mirror 可达） |
| Lingshu 灵枢 | 阿里达摩院 | 7B/32B | 7B≈4.8 GB | 医学文本为主，弱影像 | Apache-2.0 | HF `OpenSecurity/Lingshu-7B` |
| HuatuoGPT-Vision | 港中深(华为联合) | 34B | ≈20 GB ❌超预算 | 医学 VQA 强 | 研究用途 | HF | 
| HuatuoGPT-II | 港中深 | 7B/13B/34B | 7B≈4.9 GB | 中文医学文本 | Apache-2.0 | HF `FreedomIntelligence/HuatuoGPT-II-7B`（hf-mirror） |
| LLaVA-Med | 微软 | 7B | ≈4.6 GB | 病理/CXR VQA | 研究用途(微软许可) | HF `microsoft/LLaVA-Med-7B` |
| HealthGPT | 浙大(ICML'25) | 3B/14B | 3B≈2.9 GB | 多模态医学理解+生成 | Apache-2.0 | GitHub `DCDmllm/HealthGPT` |
| BiMediX2 | MBZUAI(阿联酋) | 8B | ≈5.4 GB | 双语(阿/英)医学 | 研究用途 | HF `MBZUAI/BiMediX2-8B` |
| RadFM | 上交&哈佛 | 14B | ≈8.5 GB ❌ | 2D/3D 放射通用 | 研究用途 | GitHub `chaoyi-wu/RadFM` |
| **Qwen2.5-7B-Instruct** ✅采用（总结） | 阿里 | 7B | q3≈3.8 GB | 无（纯文本，负责报告整理/总结） | Apache-2.0 | ModelScope `qwen/Qwen2.5-7B-Instruct-GGUF` |

## 二、选型结论

**主医学模型：MedGemma-4B-it（Q4_K_M + mmproj-F16）**

- 大小 2.49 GB + 视觉投影 0.85 GB ≈ **3.3 GB**，落在 4–7 GB 预算下沿，
  服务器 CPU 也能推理，GPU 加速更好；
- Gemma-3 多模态底座，官方医学指令微调，支持放射影像（CXR/CT 照片）
  理解与报告式文本生成——正好覆盖工作台的"看片 + 写所见"主链路；
- ModelScope 国内直下（`unsloth/MedGemma-4B-it-GGUF`），无需注册。

**总结模型：Qwen2.5-7B-Instruct（Q3_K_M 单文件 3.81 GB）**

- 负责流水线后段（报告生成/质控/摘要）与通用问答；
- 中文能力在同档最强，Apache-2.0，ModelScope 官方 GGUF 单文件即下即用。

**为什么不选其它**：HuatuoGPT-Vision/RadFM 超预算；Hulu-Med/LLaVA-Med
无现成 GGUF、需自行转换多模态格式（部署复杂度高）；Lingshu/灵枢偏文本。
它们全部保留在上表中，升级路线见 §四。

## 三、部署物清单（本仓库）

| 文件 | 用途 |
|---|---|
| `install-ollama.sh` | 服务器安装 Ollama（国内源优先） |
| `fetch-models.sh` | 从 ModelScope 下载两个 GGUF（约 7.2 GB，支持断点续传） |
| `Modelfile.medgemma` | 医学模型定义（含放射科系统提示词） |
| `Modelfile.qwen` | 总结模型定义 |
| `deploy-server.sh` | **一键部署**：装 Ollama + 下载 + 建模 + 起服务 |
| `verify.sh` | 验收：两条 curl 冒烟（文本 + 视觉） |
| `SERVER.md` | 服务器手册（地址、八盘挂载建议、验收标准） |

模型文件较大不入库，脚本从 ModelScope 拉取；下载地址：

```
https://modelscope.cn/models/unsloth/MedGemma-4B-it-GGUF/resolve/master/medgemma-4b-it-Q4_K_M.gguf
https://modelscope.cn/api/v1/models/unsloth/MedGemma-4B-it-GGUF/repo?FilePath=mmproj-F16.gguf
https://modelscope.cn/models/qwen/Qwen2.5-7B-Instruct-GGUF/resolve/master/qwen2.5-7b-instruct-q3_k_m.gguf
```

## 四、升级路线

1. 服务器 GPU 确认后：MedGemma 换 Q6_K（3.19 GB，精度更高）；
2. **MedGemma 1.5 已发布**（arXiv 2604.05081，原生支持 CT/MRI 三维体数据），
   待 GGUF 量化版本可用后优先升级——与本工作台的 CT 断层浏览天然契合；
3. 引入 **Hulu-Med-7B**（CT VQA 更强）：需 llama.cpp `convert_hf_to_gguf.py`
   转换 + mmproj 导出，脚本位预留；
4. 8 盘做 btrfs/mdadm 后可承载 RadFM-14B 级别模型的 vLLM 部署；
5. 接入 DICOM 原始数据（当前为截图/导出图，走视觉通道）。

论文、模型构建与机器学习基础资料见 [references.md](references.md)。

## 许可与引用

- MedGemma：Google Health AI Developer Foundations TOS（非临床研究用途）
- Qwen2.5：Apache-2.0
- 本项目仅用于教学演示，不构成任何临床决策依据。

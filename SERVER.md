# 实验室服务器手册（medagent-models）

## 服务器信息

| 项 | 值 |
|---|---|
| 内网地址 | `10.163.4.60`（SSH 22） |
| 账号 | `zcode` |
| 密码 | 见微信（截图提供） |
| 硬盘 | 8 块（本次侦察未完成，部署时按 `lsblk` 结果挂载） |
| 角色 | 医学大模型推理服务（Ollama）+ 可选 Linux 桌面端构建机 |

> ⚠️ 2026-11-27 侦察：服务器存活（ARP 可见）但对校园无线网段（10.163.0.0/18）
> 全端口被防火墙过滤。需任一条件后部署：
> 1. 老师在服务器放行本机 IP/网段（`sudo ufw allow from 10.163.11.107`）；
> 2. 换有线/教师网段再连；
> 3. 由老师代跑一次 `deploy-server.sh`。

## 部署步骤（网络可达后）

```bash
ssh zcode@10.163.4.60          # 密码见微信
sudo -i                        # 首次确认 sudo 可用
# 拷贝本仓库到服务器后：
cd medagent-models
MODEL_DIR=/data/medmodels bash deploy-server.sh   # 数据盘路径按 lsblk 调整
```

## 八盘挂载建议（部署前执行一次）

```bash
lsblk -d -o NAME,SIZE,MODEL          # 确认 8 盘与容量
# 方案 A（推荐，简单可靠）：单盘 ext4 存模型
sudo mkfs.ext4 /dev/sdX && sudo mkdir -p /data && sudo mount /dev/sdX /data
echo '/dev/sdX /data ext4 defaults 0 2' | sudo tee -a /etc/fstab
# 方案 B（容量聚合）：mdadm RAID0 / btrfs
```

## 工作台接入

桌面工作台 → 模型配置 → 服务商预设「**实验室服务器 Ollama**」：
- 接口地址 `http://10.163.4.60:11434/v1`
- 医学模型 `medgemma`，总结模型 `qwen2.5-med`
- API Key 任意填（Ollama 无鉴权；如需鉴权加反代）

## 验收清单

- [ ] `ollama list` 显示 medgemma、qwen2.5-med
- [ ] `bash verify.sh` 两条中文回复
- [ ] 工作台徽标绿色「已连接 · medgemma」
- [ ] 影像工作站上传胸片 →「分析当前图像」返回结构化所见
- [ ] 流水线运行：前 3 环节 medgemma、报告/审核环节 qwen2.5-med

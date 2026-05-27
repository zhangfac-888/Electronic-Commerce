# Electronic-Commerce Skills

> 张发财开发的电商 Claude Skills 集合。每个 Skill 都是一套有数据契约、有方法论、有经验库的工具，不是"AI 编一段套话"。

---

## 🚀 一键安装

需要先装 [Node.js](https://nodejs.org/)（多数开发者已经装了，没装的话官网下载 LTS 版即可）。

任何系统（Windows / Mac / Linux 通用）：

```bash
npx -y skills add zhangfac-888/Electronic-Commerce -g --all
```

复制一行回车 → 自动安装所有 Skills 到 `~/.claude/skills/` → 完成。

> **关于 `skills` 命令**：这是 Vercel Labs 出的 [Skills 包管理器](https://github.com/vercel-labs/skills)，
> 一个工具管所有 Skills（add / remove / update / list），相当于 Skills 界的 npm。

### 其他常用命令

```bash
# 更新到最新版（保留经验库数据）
npx -y skills update -g

# 看已安装的 Skills
npx -y skills list

# 移除
npx -y skills remove -s 详情页架构师 -g
```

### 备选方案：如果没有 Node.js

提供两个备份脚本，无需 Node.js：

**Windows PowerShell**
```powershell
iwr https://raw.githubusercontent.com/zhangfac-888/Electronic-Commerce/main/install.ps1 | iex
```

**Mac / Linux / Git-Bash**
```bash
curl -fsSL https://raw.githubusercontent.com/zhangfac-888/Electronic-Commerce/main/install.sh | bash
```

---

## 📦 包含的 Skills

| Skill | 触发词 | 说明 |
|------|--------|------|
| [详情页架构师](skills/详情页架构师-skill/) | 写详情页 / 详情页诊断 / 详情页文案 | 强制 5 项数据契约 + 12-15 屏结构 + 因果文案公式 |

（持续增加中）

---

## 💡 为什么是「集合仓库」

将来的电商 Skills（竞争策略 / 视觉规划 / 市场分析 / 选品方法论）都会加进同一个仓库。**你只装一次**，所有 Skills 自动跟新。

---

## 🎯 设计原则

所有这里的 Skills 共享下面 4 条设计纪律：

1. **不假装能做做不到的事**：抓不到天猫链接就明示，不会基于 URL 编内容。
2. **强制数据驱动**：每个 Skill 都有「启动前数据契约」，缺数据不开工。
3. **真实经验库**：每个 Skill 有 `data/` 目录积累跨会话经验，越用越懂用户。
4. **零依赖**：不依赖任何外部 API、登录态、MCP 服务（除非用户已经装了）。

---

## 🛠️ 手动安装（如果一键命令跑不通）

1. 点页面右上角 **「Code → Download ZIP」** 下载整个仓库
2. 解压
3. 把 `skills/` 下所有文件夹复制到 `~/.claude/skills/`（Windows 路径：`C:\Users\你的用户名\.claude\skills\`）

---

## 📞 联系作者

- 微信公众号：**财哥的电商思维**
- 小红书：**张发财的资料库**

方法论建议、踩坑反馈、希望补充的 Skill 类型，欢迎来找。

---

## 📄 许可

每个 Skill 目录下有独立的 LICENSE.txt。本仓库整体允许个人免费使用与修改，不允许商业售卖。详见各 Skill 的许可文件。

Copyright © 2026 张发财. All Rights Reserved.

# Sunseeker Content Automation

Sunseeker 内容相关自动化流程集合。当前包含 **GA4 Sunseeker EliteContent** 数据导出全流程。

## 仓库结构

```
ga4-sunseeker-elitecontent-export/
├── docs/
│   └── SOP-GA4-Sunseeker-EliteContent-export.md   # 完整操作手册
├── automation/
│   ├── prompt.md                                   # Cursor Automation Instructions
│   └── workflow.json                               # Cursor Automation 工作流草稿
└── skills/
    └── ga4-sunseeker-elitecontent-export/
        ├── SKILL.md                                # Cursor Agent Skill
        ├── reference.md                            # 参考文档
        └── scripts/
            └── move-export.ps1                     # CSV 移动与重命名脚本
```

## GA4 导出流程概览

从 GA4（`P00 Elite | All Sites`）导出 Blog 自然搜索页面级流量 CSV：

1. 进入报告：Life cycle → 流量获取 → 带来会话的主渠道组
2. 设置日期范围
3. 筛选：`/blog` + `Organic Search`
4. 添加维度：网页路径和屏幕类
5. 导出 CSV → 移动至本地目录 → 按时间段重命名

**本地输出目录：**

```
D:\Cursor 自动化结果存放位置\Cursor GA4-导出数据
```

**命名规则：**

```
GA4 Sunseeker EliteContent - {开始月日}-{结束月日}.csv
```

示例：`GA4 Sunseeker EliteContent - 3月16日-6月10日.csv`

## 使用方式

### Cursor Agent Skill

将 `skills/ga4-sunseeker-elitecontent-export/` 复制到 `~/.cursor/skills/`，或在对话中引用本仓库 Skill 路径。

### Cursor Automation

1. 打开 Cursor Automations 编辑器
2. 将 `automation/prompt.md` 内容粘贴到 Instructions
3. 参考 `automation/workflow.json` 配置触发器：每小时整点运行（`0 * * * *`）
4. 运行环境必须选择本地 Agent，因为导出依赖已登录 GA4 的系统 Chrome

### 文件移动脚本

```powershell
powershell -ExecutionPolicy Bypass -File ga4-sunseeker-elitecontent-export/skills/ga4-sunseeker-elitecontent-export/scripts/move-export.ps1 -StartLabel "3月16日" -EndLabel "6月10日"
```

## 环境要求

- 本地 Agent（Cloud Agent 无法直接操作本机 Chrome 下载 CSV）
- 系统 Chrome（已登录 Google / GA4）
- Chrome 远程调试：`chrome://inspect/#remote-debugging`
- `chrome-devtools MCP`（`--autoConnect`）
- 不使用 Cursor 内置浏览器

## 详细文档

见 [docs/SOP-GA4-Sunseeker-EliteContent-export.md](ga4-sunseeker-elitecontent-export/docs/SOP-GA4-Sunseeker-EliteContent-export.md)

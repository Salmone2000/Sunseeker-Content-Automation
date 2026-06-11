# GA4 Sunseeker EliteContent 导出 — 参考文档

主流程见 [SKILL.md](SKILL.md)。本文档补充 SOP 路径、数据逻辑与排障。

---

## SOP 原文位置

```
D:/Cursor 自动化结果存放位置/Cursor GA4-导出数据/SOP-GA4-Sunseeker-EliteContent-导出.md
```

Automation 相关文件同目录：

| 文件 | 用途 |
|---|---|
| `automation-GA4-Sunseeker-EliteContent-export.prompt.md` | Automation Instructions 可复制正文 |
| `automation-GA4-Sunseeker-EliteContent-export.workflow.json` | 工作流 JSON 备份 |

---

## 数据逻辑

```mermaid
flowchart TD
    A[GA4: P00 Elite All Sites] --> B[流量获取 - 主渠道组报告]
    B --> C[设置日期范围]
    C --> D[筛选: 路径包含 /blog]
    D --> E[筛选: 渠道 = Organic Search]
    E --> F[维度: 渠道组 + 网页路径]
    F --> G[导出 CSV]
    G --> H[移至本地目录]
    H --> I[重命名: GA4 Sunseeker EliteContent - 月日-月日.csv]
```

### 筛选叠加参考值

| 阶段 | 总浏览次数 | 表格行数 |
|---|---:|---:|
| 仅日期范围 | ~328 万 | — |
| + `/blog` | ~31,742 | ~4,522 |
| + Organic Search | ~15,631 | ~725 |

---

## 常见问题

| 问题 | 原因 | 处理 |
|---|---|---|
| 下拉框 fill 超时 | GA4 下拉不支持文本填充 | click option |
| 筛成 Organic Search 或 Direct | 多选菜单未关就点应用 | Escape 后重试 |
| chrome-devtools 连不上 | 远程调试未开 | `chrome://inspect/#remote-debugging` |
| Downloads 无新文件 | 下载未完成 | 等 3–5 秒再取最新 CSV |

---

## 变更记录

| 日期 | 版本 | 说明 |
|---|---|---|
| 2026-06-11 | 1.0 | 首版，与 SOP / Automation 对齐 |

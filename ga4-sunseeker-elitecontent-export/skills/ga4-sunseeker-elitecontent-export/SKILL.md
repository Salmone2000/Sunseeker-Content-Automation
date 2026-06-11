---
name: ga4-sunseeker-elitecontent-export
description: >-
  从 GA4（P00 Elite | All Sites）导出 Sunseeker EliteContent Blog 自然搜索页面级流量 CSV，
  移动至本地固定目录并按时间段重命名。适用于用户提到 GA4 Sunseeker EliteContent 导出、
  Elite Blog Organic Search 数据、流量获取报告 CSV、或需要重复执行该 GA4 自动化导出流程时。
---

# GA4 Sunseeker EliteContent 导出

**开始前 MUST 遵循系统 Chrome 规则**（`browser-system-chrome.mdc`）：用 `chrome-devtools MCP` 操作系统 Chrome，**禁止**使用 `cursor-ide-browser`。

完整 SOP 见 [reference.md](reference.md)。

---

## 固定约定

| 项 | 值 |
|---|---|
| GA4 媒体资源 | `P00 Elite \| All Sites` |
| 收藏夹入口 | `Sunseeker GA4` → `GA-4 Sunseeker Elite All Sites` |
| 报告路径 | Life cycle → 流量获取 → 流量获取情况: 带来会话的主渠道组（默认渠道组） |
| 筛选 1 | 网页路径和屏幕类 \| 包含 \| `/blog` |
| 筛选 2 | 带来会话的主渠道组（默认渠道组） \| 完全匹配 \| `Organic Search` |
| 表格维度 | 带来会话的主渠道组 + **网页路径和屏幕类**（表头旁 `+` 添加） |
| 本地目录 | `D:/Cursor 自动化结果存放位置/Cursor GA4-导出数据` |
| 命名规则 | `GA4 Sunseeker EliteContent - {开始月日}-{结束月日}.csv`（结束日期不写年份） |

**命名示例：** `GA4 Sunseeker EliteContent - 3月16日-6月10日.csv`

---

## 日期参数

- 用户指定范围 → 使用用户范围
- 未指定 → 结束日期=今天，开始日期=今天往前 86 天（约 3 个月）
- 文件名只取 `{月}{日}`，结束日期不含年份

---

## 执行清单

复制并逐项勾选：

```
- [ ] 1. 系统 Chrome 已登录 GA4，远程调试已开启
- [ ] 2. 进入流量获取主渠道组报告
- [ ] 3. 设置日期范围并等待刷新
- [ ] 4. 应用 /blog 筛选
- [ ] 5. 应用 Organic Search 筛选（Escape 关菜单后再应用）
- [ ] 6. 添加维度「网页路径和屏幕类」
- [ ] 7. 共享此报告 → 下载文件 → 下载 CSV
- [ ] 8. 移动并重命名到本地目录
- [ ] 9. 验收并回报结果
```

---

## 逐步操作

### 1. 环境与入口

- Chrome 远程调试：`chrome://inspect/#remote-debugging`
- 连接失败时提示用户开启后重试，不要改用内置浏览器
- 打开收藏夹 `GA-4 Sunseeker Elite All Sites` 或直达：
  `https://analytics.google.com/analytics/web/?hl=zh-cn#/a332831232p462899905/reports/intelligenthome`

### 2. 报告与日期

左侧导航进入主渠道组流量获取报告 → 顶部日期选择器设自定义范围 → 等待数据加载完成。

### 3. 筛选条件（AND）

**筛选 1 — Blog：**

| 维度 | 匹配类型 | 值 |
|---|---|---|
| 网页路径和屏幕类 | 包含 | `/blog` |

**筛选 2 — Organic Search：**

| 维度 | 匹配类型 | 值 |
|---|---|---|
| 带来会话的主渠道组（默认渠道组） | 完全匹配 | `Organic Search` |

**Organic Search 多选菜单铁律：**

1. 勾选 `Organic Search`
2. `Escape` 关闭菜单
3. 确认摘要只有 `'Organic Search'`，无 `'Direct'`
4. 再点「应用」

**预期顶部标签：**

```
网页路径和屏幕类 包含 '/blog' 且 带来会话的主渠道组（默认渠道组） 完全匹配 'Organic Search'
```

### 4. 添加表格维度

在「带来会话的主渠道组」表头旁点 `+`：

- **推荐：** 搜索 `网页路径和屏幕类` → 点搜索结果
- **备选：** 左侧「网页/屏幕」→ 右侧「网页路径和屏幕类」

### 5. 导出 CSV

```
共享此报告 → 下载文件 → 下载 CSV 文件
```

等待 `%USERPROFILE%/Downloads` 出现新文件（通常 3–5 秒）。

### 6. 移动并重命名

优先执行脚本（将 `{开始月日}`、`{结束月日}` 替换为实际值）：

```powershell
powershell -ExecutionPolicy Bypass -File scripts/move-export.ps1 -StartLabel "3月16日" -EndLabel "6月10日"
```

或在 skill 目录外运行时传入完整路径：

```powershell
powershell -ExecutionPolicy Bypass -File "C:/Users/13696/.cursor/skills/ga4-sunseeker-elitecontent-export/scripts/move-export.ps1" -StartLabel "3月16日" -EndLabel "6月10日"
```

---

## 浏览器自动化规范

### 下拉框：点击选项，不用 fill

```
click(combobox) → take_snapshot(verbose=true) → click(option)
```

适用于：维度、匹配类型、日期粒度。文本值（如 `/blog`）仍用 `fill`。

### 等待加载

每次改日期或应用筛选后，等进度条消失、表格数字刷新再继续。

---

## 完成回报模板

导出成功后回复：

```markdown
## GA4 Sunseeker EliteContent 导出完成

- **文件路径：** ...
- **文件大小：** ...
- **日期范围：** ...
- **筛选标签：** 网页路径和屏幕类 包含 '/blog' 且 ... 完全匹配 'Organic Search'
- **表格行数：** ...
- **示例行（前 3）：** ...
```

任一步失败：说明卡在哪步、当前页面状态、建议下一步；**不要静默跳过**。

---

## 验收要点

- [ ] 日期范围正确
- [ ] 两条 AND 筛选标签均存在
- [ ] 表格含「网页路径和屏幕类」列
- [ ] CSV 在 `D:/Cursor 自动化结果存放位置/Cursor GA4-导出数据`
- [ ] 文件名符合命名规则
- [ ] CSV 抽查：仅 Organic Search，路径含 `/blog`

---

## 附加资源

- 完整 SOP 与数据逻辑图：[reference.md](reference.md)
- 文件移动脚本：[scripts/move-export.ps1](scripts/move-export.ps1)
- Cursor Automation 草稿：`D:/Cursor 自动化结果存放位置/Cursor GA4-导出数据/automation-GA4-Sunseeker-EliteContent-export.workflow.json`

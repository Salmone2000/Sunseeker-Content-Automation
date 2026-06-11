# GA4 Sunseeker EliteContent 数据导出 SOP

> 版本：1.0  
> 适用项目：Sunseeker Elite（All Sites）  
> 数据用途：Blog 自然搜索（Organic Search）页面级流量分析  
> 最后验证：2026-06-11

---

## 1. 目标与产出

从 Google Analytics 4 导出 **Blog + Organic Search** 的页面级流量明细，保存到本地固定目录，并按统一规则命名。

| 项目 | 说明 |
|------|------|
| GA4 媒体资源 | `P00 Elite \| All Sites` |
| 报告类型 | 流量获取 → 带来会话的主渠道组（默认渠道组） |
| 筛选逻辑 | 路径包含 `/blog` **且** 渠道为 `Organic Search` |
| 表格维度 | 带来会话的主渠道组 + 网页路径和屏幕类 |
| 本地目录 | `D:\Cursor 自动化结果存放位置\Cursor GA4-导出数据` |
| 命名规则 | `GA4 Sunseeker EliteContent - {开始月日}-{结束月日}.csv` |

**命名示例：**

```
GA4 Sunseeker EliteContent - 3月16日-6月10日.csv
```

> 结束日期不写年份；开始日期保留「月日」格式即可。

---

## 2. 环境与前置条件

### 2.1 浏览器与自动化

- 使用 **系统 Chrome**（已登录 Google 账号）
- 通过 `chrome-devtools MCP`（`--autoConnect`）连接本机 Chrome
- **不要**使用 Cursor 内置浏览器（`cursor-ide-browser`）
- Chrome 需开启远程调试：`chrome://inspect/#remote-debugging`

### 2.2 GA4 入口

Chrome 收藏夹路径：

```
书签栏 → Sunseeker GA4 → GA-4 Sunseeker Elite All Sites
```

直达 URL（登录后可用）：

```
https://analytics.google.com/analytics/web/?hl=zh-cn#/a332831232p462899905/reports/intelligenthome
```

### 2.3 本地目录

若目录不存在，先创建：

```
D:\Cursor 自动化结果存放位置\Cursor GA4-导出数据
```

---

## 3. 操作流程（7 步）

### 步骤 1：进入报告

左侧导航：

```
Life cycle（生命周期）
  → 流量获取
    → 流量获取情况: 带来会话的主渠道组（默认渠道组）
```

### 步骤 2：设置日期范围

1. 点击顶部日期选择器
2. 选择自定义起止日期
3. 应用并等待数据刷新

**本次示例：** 2026年3月16日 – 2026年6月10日

### 步骤 3：添加第一个筛选（Blog 路径）

| 字段 | 值 |
|------|-----|
| 维度 | 网页路径和屏幕类 |
| 匹配类型 | 包含 |
| 值 | `/blog` |

点击 **应用**，等待页面加载完成。

**预期变化：** 总浏览次数显著下降（仅保留 blog 页面）。

### 步骤 4：添加第二个筛选（自然搜索）

| 字段 | 值 |
|------|-----|
| 维度 | 带来会话的主渠道组（默认渠道组） |
| 匹配类型 | 完全匹配 |
| 值 | `Organic Search`（从维度值列表勾选） |

**重要：** 勾选 Organic Search 后，先按 `Escape` 关闭下拉菜单，确认摘要只有 `'Organic Search'`，再点 **应用**。

**预期顶部标签：**

```
网页路径和屏幕类 包含 '/blog' 且 带来会话的主渠道组（默认渠道组） 完全匹配 'Organic Search'
```

### 步骤 5：添加表格维度（页面路径）

在 Data Table 表头「带来会话的主渠道组」旁的 **+**：

**方式 A（推荐）：** 搜索框输入 `网页路径和屏幕类` → 点击搜索结果

**方式 B：** 左侧点「网页/屏幕」→ 右侧点「网页路径和屏幕类」

**预期表格结构：**

| 带来会话的主渠道组 | 网页路径和屏幕类 | 浏览次数 |
|-------------------|------------------|----------|
| Organic Search | /global/blog/earth-day-quiz | 443 |
| Organic Search | /global/blog/best-robot-mower-for-hills | 315 |

### 步骤 6：导出 CSV

```
共享此报告
  → 下载文件
    → 下载 CSV 文件
```

等待 Chrome 默认下载目录出现新文件（通常为 `C:\Users\<用户名>\Downloads`）。

### 步骤 7：移动并重命名

1. 将最新 CSV **移动**到目标目录（非复制）
2. 按命名规则重命名

**PowerShell 示例：**

```powershell
$dir = "D:\Cursor 自动化结果存放位置\Cursor GA4-导出数据"
$downloads = "$env:USERPROFILE\Downloads"
$start = "3月16日"      # 按实际导出范围修改
$end = "6月10日"        # 结束日期不写年份
$newName = "GA4 Sunseeker EliteContent - ${start}-${end}.csv"

$csv = Get-ChildItem -Path $downloads -Filter "*.csv" |
  Sort-Object LastWriteTime -Descending |
  Select-Object -First 1

Move-Item -LiteralPath $csv.FullName -Destination (Join-Path $dir $newName) -Force
```

---

## 4. 数据逻辑

```mermaid
flowchart TD
    A[GA4: P00 Elite All Sites] --> B[报告: 流量获取 - 主渠道组]
    B --> C[设置日期范围]
    C --> D[筛选: 路径包含 /blog]
    D --> E[筛选: 渠道 = Organic Search]
    E --> F[维度: 渠道组 + 网页路径]
    F --> G[导出 CSV]
    G --> H[移至本地目录]
    H --> I[重命名: GA4 Sunseeker EliteContent - 月日-月日.csv]
```

### 筛选叠加效果（参考值）

| 阶段 | 总浏览次数 | 表格行数 | 说明 |
|------|-----------|----------|------|
| 仅日期范围 | ~328 万 | — | 全站 |
| + `/blog` | ~31,742 | ~4,522 | 所有渠道 blog |
| + Organic Search | ~15,631 | ~725 | 自然搜索 blog |

---

## 5. 自动化操作规范

### 5.1 下拉框：点击选项，不用 fill

适用于：维度选择、匹配类型、日期粒度等。

```
1. click(combobox) 展开
2. take_snapshot(verbose=true) 获取 option
3. click(option "包含")
```

文本输入框（如 `/blog`）仍使用 `fill`。

### 5.2 多选维度值菜单

选完 `Organic Search` 后：

1. `Escape` 关闭菜单
2. 确认摘要无 `'Direct'` 等误选项
3. 再点「应用」

### 5.3 等待数据加载

每次应用筛选或改日期后，等待页面进度条消失、表格数字刷新，再进行下一步。

---

## 6. 验收清单

导出完成后逐项确认：

- [ ] 日期范围正确
- [ ] 顶部有两条 AND 筛选标签（`/blog` + `Organic Search`）
- [ ] 表格含「网页路径和屏幕类」列
- [ ] CSV 已移至 `D:\Cursor 自动化结果存放位置\Cursor GA4-导出数据`
- [ ] 文件名符合 `GA4 Sunseeker EliteContent - {月日}-{月日}.csv`
- [ ] 打开 CSV 抽查：首列为渠道，含 `/blog` 路径，无 Direct/Paid 等渠道

---

## 7. 常见问题

| 问题 | 原因 | 处理 |
|------|------|------|
| 下拉框 fill 超时 | GA4 下拉不支持文本填充 | 改用 click option |
| 筛成 Organic Search 或 Direct | 多选菜单未关闭就点应用 | Escape 关菜单后重试 |
| chrome-devtools 连不上 | 远程调试未开 | 打开 `chrome://inspect/#remote-debugging` |
| 下载目录找不到文件 | 下载未完成 | 等待 3–5 秒后按修改时间取最新 CSV |

---

## 8. 变更记录

| 日期 | 版本 | 说明 |
|------|------|------|
| 2026-06-11 | 1.0 | 首版：完整导出流程、命名规则、操作规范 |

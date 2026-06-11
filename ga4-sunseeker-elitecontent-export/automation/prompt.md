# Cursor Automation Prompt — GA4 Sunseeker EliteContent 导出

> 配套 SOP：`SOP-GA4-Sunseeker-EliteContent-导出.md`  
> 工作流 JSON：`automation-GA4-Sunseeker-EliteContent-export.workflow.json`

将下方 **Prompt 正文** 粘贴到 Cursor Automation 的 Instructions 字段。

---

## Prompt 正文

```
执行 GA4 Sunseeker EliteContent 数据导出全流程。必须遵循本地 SOP：D:\Cursor 自动化结果存放位置\Cursor GA4-导出数据\SOP-GA4-Sunseeker-EliteContent-导出.md。

## 运行参数
- 若触发消息或用户补充中给出了日期范围，使用该范围；否则默认：结束日期=今天，开始日期=今天往前推 86 天（约 3 个月）。
- 文件名格式：GA4 Sunseeker EliteContent - {开始月日}-{结束月日}.csv（结束日期不写年份）
- 示例：GA4 Sunseeker EliteContent - 3月16日-6月10日.csv

## 环境要求
- 必须在本地 Agent 运行；Cloud Agent 没有本机 Chrome 登录态，无法直接下载 GA4 CSV
- 使用系统 Chrome + chrome-devtools MCP（不要用 Cursor 内置浏览器）
- Chrome 已登录 Google 账号且已开启远程调试
- 若连接失败，提示用户打开 chrome://inspect/#remote-debugging 后重试

## 执行步骤（按顺序，不可跳步）
1. 打开收藏夹「GA-4 Sunseeker Elite All Sites」，进入报告：Life cycle → 流量获取 → 流量获取情况: 带来会话的主渠道组（默认渠道组）
2. 设置日期范围为本次参数
3. 添加筛选：网页路径和屏幕类 | 包含 | /blog，应用并等待加载
4. 添加筛选：带来会话的主渠道组（默认渠道组） | 完全匹配 | Organic Search；勾选后先 Escape 关闭多选菜单，确认无 Direct 误选，再应用
5. 在表格「带来会话的主渠道组」表头旁点击 +，添加维度「网页路径和屏幕类」
6. 点击「共享此报告」→「下载文件」→「下载 CSV 文件」
7. 等待下载完成后，将 %USERPROFILE%\Downloads 中最新 CSV 移动到 D:\Cursor 自动化结果存放位置\Cursor GA4-导出数据
8. 重命名为 GA4 Sunseeker EliteContent - {开始月日}-{结束月日}.csv

## 操作规范
- 下拉框（维度、匹配类型）：点击展开 → verbose snapshot → 点击选项；禁止对下拉框使用 fill
- 文本值（如 /blog）：使用 fill
- 每次应用筛选或改日期后，等待数据刷新完成再继续

## 完成回报
导出成功后回复：
- 最终文件完整路径
- 文件大小
- 日期范围
- 筛选标签文本
- 表格总行数
- 前 3 行示例数据

若任一步失败，说明卡在哪一步、页面状态和下一步建议，不要静默跳过。
```

---

## 建议 Automation 配置

| 字段 | 建议值 |
|------|--------|
| 名称 | GA4 Sunseeker EliteContent 导出 |
| 描述 | 从 GA4 导出 Blog 自然搜索页面级流量 CSV 至本地固定目录 |
| 触发器 | 每小时整点运行（cron: `0 * * * *`） |
| 运行环境 | **本地 Agent**（需本机 Chrome 已登录 GA4） |
| Tools | 默认（Shell + MCP）；不依赖 Cloud Agent |

> **注意：** 此流程依赖本机 Chrome 与 GA4 登录态，Cloud Agent 无法直接操作你的浏览器。请在 Automations 编辑器中选择本地运行，或仅在本地手动触发。

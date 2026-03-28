# workflow — 个人 LLM 软件开发流水线（母版）

本仓库是 **devflow** 的**唯一权威母版**：任务模板、外联提示词、脱敏策略、Cursor 规则。现场目录放在工作区根（例如 `shaanxi-main/devflow/`），与 `usercenter`、`fed-beijing-pc` 等子仓为**兄弟目录**。

## 目录说明

| 路径 | 说明 |
|------|------|
| `templates/task/` | `00`–`40` 任务文件模板 + `notes.md` |
| `templates/cursor/` | 子仓用 `devflow-pointer.mdc` 样例 |
| `prompts/` | 外联 LLM 三段式提示词（脱敏后使用） |
| `policy/redaction.md` | 禁区与外联前检查清单 |
| `.cursor/rules/dev-pipeline.mdc` | 主流水线门禁（同步到现场 `devflow`） |
| `packaging/devflow/README.md` | 复制为现场 `devflow/README.md` |
| `scripts/sync-to-devflow.ps1` | 单向同步到现场 `devflow` |
| `examples/sample-task/` | 示例任务布局与 `_current` 样例 |
| `docs/superpowers/specs/` | 设计说明 |
| `docs/superpowers/plans/` | 实现计划 |

## 首次部署到 `shaanxi-main/devflow`

1. 在 `shaanxi-main` 下创建 `devflow` 文件夹（若尚无）。
2. 在本仓库根执行（按你的路径修改）：

```powershell
Set-Location "c:\Users\seen\.openclaw\workspace\projects\workflow"
.\scripts\sync-to-devflow.ps1 -DevflowRoot "D:\你的路径\shaanxi-main\devflow"
```

3. **手动**创建 `devflow/tasks/` 与 `devflow/tasks/_current.txt`（单行，如 `tasks/2026-03-28-my-task/`）。
4. 新建任务时：复制 `devflow/templates/task/` 下文件到 `devflow/tasks/<YYYY-MM-DD-slug>/`。

**禁止：** 用同步脚本覆盖 `tasks/`（脚本本身不触碰 `tasks/`）。

## 多根工作区（Cursor 推荐）

将以下文件夹加入同一工作区：

- `.../shaanxi-main/devflow`
- `.../shaanxi-main/usercenter`
- `.../shaanxi-main/fed-beijing-pc`
- `.../shaanxi-main/docs`（若有且会改其中文件）

主规则在 `devflow/.cursor/rules/`（由母版同步）。若**只单独打开**某一子仓，把 `templates/cursor/devflow-pointer.mdc` 复制到该仓 `.cursor/rules/`。

## 母版 → 现场策略

- **单向同步**：母版更新 → 运行 `sync-to-devflow.ps1`；不向母版回写现场副本。
- **长期分叉**：在现场 `local-overrides/README.md` 记录（见设计 spec 第 4.5 节）。

## 文档

- 设计：`docs/superpowers/specs/2026-03-28-llm-dev-pipeline-design.md`
- 计划：`docs/superpowers/plans/2026-03-28-llm-dev-pipeline.md`

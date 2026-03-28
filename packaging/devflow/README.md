# 个人 devflow（现场说明）

本目录由母版仓库的 `scripts/sync-to-devflow.ps1` 复制为 **`devflow/README.md`**，便于你只打开 `devflow` 文件夹时也能阅读。

## 任务在哪

- 任务根目录：`tasks/`
- 当前任务指针：`tasks/_current.txt`（**一行**，相对 `devflow/` 的路径，例如 `tasks/2026-03-28-my-task/`）
- 每个任务一个子文件夹，内含 `00-envelope.md` … `40-ship.md`（从 `templates/task/` 复制）

## 如何更新模板 / 规则

模板、提示词、策略、Cursor 规则在 **母版仓库**（`workflow`）维护。在母版仓库根目录执行：

```powershell
.\scripts\sync-to-devflow.ps1 -DevflowRoot 'D:\你的路径\shaanxi-main\devflow'
```

**不会**覆盖 `tasks/`。首次使用前请自行创建 `tasks/` 与 `_current.txt`。

## 与母版分叉

若现场临时改过 `prompts/` 或 `policy/` 且未回到母版：在 `local-overrides/README.md` 记录差异与合并计划（见母版设计 spec 第 4.5 节）。

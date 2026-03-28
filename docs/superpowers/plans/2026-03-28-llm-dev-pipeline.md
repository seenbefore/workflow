# 个人 LLM 软件开发流水线 — 实现计划

> **For agentic workers:** REQUIRED SUB-SKILL: 使用 `superpowers:subagent-driven-development`（推荐）或 `superpowers:executing-plans` 按任务逐步实施。步骤使用 `- [ ]` 复选框跟踪进度。

**Goal:** 在母版仓库 `workflow` 中落地 spec 规定的 MVP：**任务模板（00–40）**、**脱敏策略**、**外联提示词**、**Cursor 规则（devflow 主规则 + 子仓 pointer 样例）**、**根 README 与同步说明**；不包含阶段 3 CLI。

**Architecture:** 所有可版本化资产集中在 `workflow/`。你在 Windows 上通过 **复制或 PowerShell 同步** 将 `templates/`、`prompts/`、`policy/`、`.cursor/rules/` 推到 `shaanxi-main/devflow/`；`tasks/` 仅在现场创建，母版只提供 `examples/` 演示目录结构。占位符统一为 `___FILL___`（或明确勾选），便于人工与将来 CLI 校验。

**Tech Stack:** Markdown、Cursor `.mdc` 规则（YAML frontmatter）、可选 PowerShell `robocopy` 同步脚本。

**Spec 依据:** `docs/superpowers/specs/2026-03-28-llm-dev-pipeline-design.md`

**前提:** 本仓库已为 Git 仓库（若从零目录开始，先执行 `git init` 再跟做各任务的 `git commit`）。

---

## 文件结构总览（本仓库内将创建/修改）

| 路径 | 职责 |
|------|------|
| `templates/task/00-envelope.md` | 任务信封 + 必填键注释块 |
| `templates/task/10-impact.md` | 影响面 / 回归面 |
| `templates/task/20-plan.md` | 轨道勾选 + 轻量里程碑 |
| `templates/task/30-verify.md` | 分层验证 + 外联用途行 |
| `templates/task/40-ship.md` | MR 摘要 + 企微回执草稿 |
| `templates/task/notes.md` | 可选本地速记 |
| `policy/redaction.md` | 禁区 + 外联前检查清单 |
| `prompts/external-llm-acceptance.md` | 脱敏：验收标准改写 |
| `prompts/external-llm-edge-cases.md` | 脱敏：边界/负面用例 |
| `prompts/external-llm-wecom-reply.md` | 脱敏：企微回执润色 |
| `.cursor/rules/dev-pipeline.mdc` | 母版内「样例/可同步」主规则（复制到 `devflow/.cursor/rules/`） |
| `templates/cursor/devflow-pointer.mdc` | 子仓用 pointer 模板（复制到 `usercenter/.cursor/rules/` 等） |
| `scripts/sync-to-devflow.ps1` | 可选：单向同步到 `..\shaanxi-main\devflow` |
| `examples/sample-task/_current.example.txt` | `_current.txt` 单行示例 |
| `examples/sample-task/2026-03-28-example-task/` | 示例任务目录（各文件可从模板复制） |
| `README.md` | 母版用途、首次安装、多根工作区、同步策略 |
| `packaging/devflow/README.md` | 现场 `devflow/README.md` 的来源（脚本 `Copy-Item`，不用 robocopy 进 `templates/`） |

---

## Task 1: 创建目录骨架

**Files:**
- Create: `templates/task/`（空目录占位：放一个 `.gitkeep` 或跳过，下一任务直接写文件）
- Create: `policy/`, `prompts/`, `templates/cursor/`, `packaging/devflow/`, `examples/sample-task/2026-03-28-example-task/`, `scripts/`

- [ ] **Step 1:** 在仓库根下创建上述目录（无文件也可先建文件夹）。

- [ ] **Step 2:** 提交

```powershell
Set-Location "c:\Users\seen\.openclaw\workspace\projects\workflow"
git add -A
git status
# 若仅有空目录，Git 可能不跟踪；可跳过本提交，待 Task 2 一并提交
```

**预期:** `templates/task` 等路径存在。

---

## Task 2: `templates/task/00-envelope.md`

**Files:**
- Create: `templates/task/00-envelope.md`

- [ ] **Step 1:** 新建文件，**完整**写入下面内容（与 spec §5.1.1 键名一致）。

```markdown
# 任务信封

<!--
DEVFLOW_REQUIRED_KEYS: task_title, source_wecom, acceptance_one_liner, scope_in, scope_out, repos_branches, sensitivity
-->

> 30–60 秒填完必填项再改子仓代码。占位符 `___FILL___` 全部替换为非空；无则写 `无` 或 `N/A`。

## task_title

___FILL___

## source_wecom

（群/人/日期/要点摘要；**不得**含客户标识、内网 URL、订单号等）

___FILL___

## acceptance_one_liner

（可验证的一句话）

___FILL___

## scope_in

最多 5 条。

- ___FILL___

## scope_out

至少 1 条（可写「无」）。

- ___FILL___

## 仓库与分支

（与键 `repos_branches` 同一张表；**涉及几个仓库填几行**，可删除示例行或新增行，如含 `docs` 子仓。）

| 仓库 | 分支 |
|------|------|
| usercenter | ___FILL___ |
| fed-beijing-pc | ___FILL___ |

## sensitivity

任选：`none` | `public-internal` | `pii` | `finance` | `other`

___FILL___

### 可选

- **due_date:** ___FILL___
- **requester_role（脱敏）:** ___FILL___
- **links_internal:** 内网链接写「见企微」，勿贴 URL ___FILL___

## 阻塞问题列表

- ___FILL___ 或 无

---

## 信封 30 秒自检（人工 / 规则降级时用）

外联前与开工前快速过一遍（**不等于** `policy/redaction.md` 的外联清单，二者都该做）：

- [ ] `task_title` 已填且与企微口径一致（语义级）
- [ ] `acceptance_one_liner` 可验证、非空话
- [ ] `scope_in` / `scope_out` 已填（Out 可写「无」）
- [ ] `仓库与分支` 表与当前检出分支一致（可增删行，**不必**两行都填）
- [ ] `sensitivity` 已选；若含敏感域，外联已按 `policy/redaction.md` 脱敏

---

## 热修补录

若紧急热修：允许先改代码，**30 分钟内**补齐本文件与 `10-impact.md`。
```

- [ ] **Step 2:** 提交

```powershell
git add templates/task/00-envelope.md
git commit -m "feat(templates): add task envelope 00-envelope"
```

---

## Task 3: `templates/task/10-impact.md`

**Files:**
- Create: `templates/task/10-impact.md`

- [ ] **Step 1:** 写入以下内容。

```markdown
# 影响面 / 回归面（10-impact）

> 较大改动前补齐关键项；不确定就列「待确认」并在企微对齐。

## 变更摘要

___FILL___

## 模块与边界

- 涉及模块/领域（语义级，勿贴路径/类名）：___FILL___
- 对外契约是否变化（API/事件/DB 语义）：是 / 否 — 说明：___FILL___

## 数据 / 权限 / 安全

- 数据读写变化：___FILL___
- 权限/鉴权影响：___FILL___

## 回归面（可能波及的调用方/页面）

- ___FILL___

## 回滚思路

- ___FILL___

## 待确认问题

- ___FILL___ 或 无
```

- [ ] **Step 2:** `git add` + `git commit -m "feat(templates): add 10-impact"`

---

## Task 4: `templates/task/20-plan.md`

**Files:**
- Create: `templates/task/20-plan.md`

- [ ] **Step 1:** 写入以下内容（轨道 A–D 与 spec 一致；注明与痛点 A–E 无关）。

```markdown
# 计划与轨道（20-plan）

> 轨道标签 **A–D** 表示交付类型，与「痛点 A–E」无关。

## 所选轨道（可多选）

- [ ] 轨道 A — 代码进仓（MR）
- [ ] 轨道 B — 演示交付
- [ ] 轨道 C — 方案/文档评审
- [ ] 轨道 D — 运维/变更

## 里程碑（3–7 条，可勾选）

- [ ] ___FILL___
- [ ] ___FILL___
- [ ] ___FILL___

## 未选轨道对应段落

未选轨道在 `30-verify` / `40-ship` 中填 **N/A** 即可。
```

- [ ] **Step 2:** `git commit -m "feat(templates): add 20-plan with tracks"`

---

## Task 5: `templates/task/30-verify.md`

**Files:**
- Create: `templates/task/30-verify.md`

- [ ] **Step 1:** 写入以下内容。

```markdown
# 分层验证（30-verify）

**外联仅用于：** （填写 `prompts/` 下文件名，或写 `无`） ___FILL___

> 按 `20-plan` 所选轨道勾选；每项保留**证据**（命令、用例编号、截图位置）。

## 自动化测试

- [ ] 单测/接口测：___证据___
- [ ] CI：___证据___ 或 N/A

## 手工 / 验收

- [ ] 验收清单逐条：___证据___

## 环境

- [ ] 本地 / 测试 / 预发（按轨道选）：___证据___

## 回归范围

- [ ] 受影响功能复测：___证据___

## 安全 / 合规点查

- [ ] 鉴权/敏感数据/日志脱敏：___证据___ 或 N/A

## 演示专用（轨道 B）

- [ ] 演示路径与数据准备：___证据___ 或 N/A

## 运维专用（轨道 D）

- [ ] 变更命令与观测点：___证据___ 或 N/A
```

- [ ] **Step 2:** `git commit -m "feat(templates): add 30-verify"`

---

## Task 6: `templates/task/40-ship.md` 与 `notes.md`

**Files:**
- Create: `templates/task/40-ship.md`
- Create: `templates/task/notes.md`

- [ ] **Step 1:** `40-ship.md` 内容：

```markdown
# 交付（40-ship）

## MR / 变更摘要（轨道 A / D）

___FILL___ 或 N/A

## 企微回执草稿（可复制）

___FILL___

## 已知限制

___FILL___ 或 无
```

- [ ] **Step 2:** `notes.md` 内容：

```markdown
# 本地速记（可选）

仅本地粗糙记录；**不要**写密钥、token、客户标识。
```

- [ ] **Step 3:** `git commit -m "feat(templates): add 40-ship and notes"`

---

## Task 7: `policy/redaction.md`

**Files:**
- Create: `policy/redaction.md`

- [ ] **Step 1:** 写入 spec §6 的禁区、允许范围 + §6.2 检查清单（作为文末「外联前 30 秒」）。

```markdown
# 脱敏与禁区（policy/redaction）

## 绝对禁止进入外联 LLM

- 业务源代码、配置文件片段、SQL、日志原文
- 接口路径、参数结构、栈追踪、JSON 响应体
- 客户/用户标识、订单号、手机号、内网域名/IP、仓库 URL
- 密钥、token、账号密码

## 允许

- 业务语义与规则的自然语言概括
- 已脱敏的验收描述、边界场景讨论（不含实现细节）

## 外联允许用途

- 改写验收标准、脑暴边界/负面用例、润色里程碑与企微回执

## 外联禁止用途

- 「读仓库找 bug」「根据代码重构」「根据日志定位」——留在本地 IDE/终端

## 回流

外联输出写入任务文件前做臆测核查；内部专有名词未验证则标 **待核实**。只摘录结论块。

---

## 外联前 30 秒检查（复制外联前逐条打勾）

- [ ] 已去除路径/类名/函数名/表名/字段名（或已泛化为业务域）
- [ ] 已去除 URL/端口/环境名/具体仓库名
- [ ] 已去除任何 id/手机号/订单号等标识
- [ ] 已去除栈追踪、JSON、代码块；仅保留现象级描述
```

- [ ] **Step 2:** `git commit -m "feat(policy): add redaction and pre-flight checklist"`

---

## Task 8: `prompts/external-llm-*.md`（三段式）

**Files:**
- Create: `prompts/external-llm-acceptance.md`
- Create: `prompts/external-llm-edge-cases.md`
- Create: `prompts/external-llm-wecom-reply.md`

- [ ] **Step 1:** 三个文件均采用 **Context / Constraints / Task** 结构；**Constraints** 中明确写：不要代码、不要实现、不要索要文件内容。以下为三份**全文**，分别保存为对应文件名。

`external-llm-acceptance.md` 全文：

```markdown
# 外联提示词：验收标准改写

## Context（仅粘贴脱敏后的业务语义）

（在此处粘贴：背景、目标用户角色、当前行为、期望行为——不要贴代码或接口细节。）

## Constraints

- 不要索要或输出代码、SQL、配置、日志、栈追踪。
- 不要推断内部系统名称；不确定就列假设并标注「待核实」。
- 输出使用简体中文，条理清晰。

## Task

把上述需求改写成 **可验证的验收标准** 列表（Given/When/Then 或检查项列表均可）。
```

`external-llm-edge-cases.md` 全文：

```markdown
# 外联提示词：边界与负面用例

## Context（仅粘贴脱敏后的业务语义）

（在此处粘贴：功能目的、主要成功路径、已知约束——不要贴代码或接口细节。）

## Constraints

- 不要索要或输出代码、SQL、配置、日志、栈追踪。
- 不要编造内部字段或系统名词；不确定标注「待核实」。
- 输出使用简体中文。

## Task

列出 **边界情况、负面路径、权限相关场景**（表格或条目列表）。每个条目一句话，可测、可观察。
```

`external-llm-wecom-reply.md` 全文：

```markdown
# 外联提示词：企微同步回执

## Context（仅粘贴脱敏后的业务语义）

（在此处粘贴：做了什么、未做什么、风险、需对方确认的点——不要贴代码、链接、内网地址。）

## Constraints

- 不要输出代码块；不要包含 URL、IP、仓库名、环境名。
- 语气专业简洁；不确定标注「待核实」。
- 输出使用简体中文。

## Task

写一段可直接发到企业微信的 **同步回复**（建议含：结论 1 段、要点列表、待确认问题、下一步）。
```

- [ ] **Step 2:** `git commit -m "feat(prompts): add external LLM prompt templates"`

---

## Task 9: `.cursor/rules/dev-pipeline.mdc`

**Files:**
- Create: `.cursor/rules/dev-pipeline.mdc`

- [ ] **Step 1:** 使用 Cursor 规则 frontmatter + 正文（复制到 `devflow/.cursor/rules/` 后，`alwaysApply` 可按需改为按路径匹配）。建议 **多根工作区** 下对子仓生效：使用 `globs` 覆盖 `**/*` 或分别添加规则文件。

```markdown
---
description: 个人 devflow 流水线 — 先读任务信封再改子仓代码；外联须脱敏
alwaysApply: true
---

# Devflow 流水线门禁

## 路径约定

- 任务指针：`devflow/tasks/_current.txt`（单行，相对 `devflow/`，如 `tasks/2026-03-28-my-task/`）
- 当前任务目录：`devflow/tasks/.../` 下 `00-envelope.md` 等为事实来源

## 修改业务代码前（usercenter / fed-beijing-pc / docs）

1. 读取 `tasks/_current.txt` 解析任务目录；打开对应 `00-envelope.md`。
2. 检查 `00-envelope.md` 中 `___FILL___` 是否仍留在 **必填段**（task_title、source_wecom、acceptance_one_liner、scope_in、scope_out、仓库表、sensitivity）。若有残留：先引导用户补齐，再改代码。
3. 若 `.mdc` 无法可靠解析占位符，则 **口头强提醒** 用户完成 `00-envelope.md` 文末 **「信封 30 秒自检」** 勾选，不要假装已自动验证。

## 外联 LLM

- 组装外联内容时只使用 `devflow/prompts/` 模板 + 已脱敏文本；遵守 `devflow/policy/redaction.md`。
- **禁止**从子仓读取代码块写入外联提示。

## 提交 / MR 前

- 提醒检查 `30-verify.md` 是否覆盖 `20-plan` 所选轨道的最小项，并附有证据摘要。

## Superpowers

- 若用户显式运行 brainstorming / writing-plans：服从用户指令，但计划摘要应回写或链接到当前任务目录，避免仅存在于对话线程。
```

- [ ] **Step 2:** `git add .cursor/rules/dev-pipeline.mdc` + `git commit -m "feat(cursor): add dev-pipeline rule template"`

---

## Task 10: `templates/cursor/devflow-pointer.mdc`

**Files:**
- Create: `templates/cursor/devflow-pointer.mdc`

- [ ] **Step 1:** 供子仓使用；**相对路径**从 `usercenter` 指向 `../devflow`（若 `docs` 子仓则同样 `../devflow`）。

```markdown
---
description: 指向工作区根 devflow 任务指针（单仓打开 Cursor 时使用）
alwaysApply: true
---

# Devflow 指针

本仓库与 `devflow` 为兄弟目录。开始改本仓库代码前：

1. 读取 `../devflow/tasks/_current.txt` 获取当前任务相对路径（相对于 `devflow/`）。
2. 打开 `../devflow/<该路径>/00-envelope.md` 并遵守其中约束。

任务文件不跟随本 Git 仓库分支；以信封内「仓库与分支」表为准。
```

- [ ] **Step 2:** `git commit -m "feat(cursor): add devflow-pointer template for sibling repos"`

---

## Task 11: `packaging/devflow/README.md` + `scripts/sync-to-devflow.ps1`（可选但推荐）

**Files:**
- Create: `packaging/devflow/README.md`
- Create: `scripts/sync-to-devflow.ps1`

- [ ] **Step 1:** 新建 `packaging/devflow/README.md`，面向「只打开 `devflow` 文件夹」时的读者，包含：任务目录在 `tasks/`、`_current.txt` 格式、`.\scripts\sync-to-devflow.ps1` 从母版更新模板的方向说明（脚本实际在母版仓库；此处写**使用现场**的维护方式：定期在母版运行脚本指向本 `devflow` 根）、以及 `local-overrides/README.md` 分叉约定一句话。

- [ ] **Step 2:** 实现**单向**同步脚本：模板、提示词、策略、cursor 规则 → 目标 `devflow`。使用 `robocopy`（Windows 自带）。**不得**对 `tasks/` 使用 MIR。将 `packaging/devflow/README.md` **Copy-Item** 到 `$DevflowRoot\README.md`（`-Force`），避免与 `templates/` 混步进子目录。

```powershell
param(
  [Parameter(Mandatory = $true)]
  [string]$DevflowRoot
)

$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $PSScriptRoot

$pairs = @(
  @("$here\templates", "$DevflowRoot\templates"),
  @("$here\prompts", "$DevflowRoot\prompts"),
  @("$here\policy", "$DevflowRoot\policy"),
  @("$here\.cursor\rules", "$DevflowRoot\.cursor\rules")
)

foreach ($p in $pairs) {
  $src = $p[0]
  $dst = $p[1]
  if (-not (Test-Path $src)) { throw "Missing source: $src" }
  New-Item -ItemType Directory -Force -Path $dst | Out-Null
  robocopy $src $dst /MIR /NFL /NDL /NJH /NJS | Out-Host
  if ($LASTEXITCODE -ge 8) { throw "robocopy failed: $src -> $dst (code $LASTEXITCODE)" }
}

$siteReadme = Join-Path $here "packaging\devflow\README.md"
if (Test-Path $siteReadme) {
  Copy-Item $siteReadme (Join-Path $DevflowRoot "README.md") -Force
}

Write-Host "Synced templates/prompts/policy/.cursor/rules + README -> $DevflowRoot (tasks/ untouched)"
```

- [ ] **Step 3:** 在仓库根 `README.md`（Task 12）中说明：首次需手动创建 `devflow/tasks/` 与 `_current.txt`；同步命令示例：`.\scripts\sync-to-devflow.ps1 -DevflowRoot 'D:\path\to\shaanxi-main\devflow'`。

- [ ] **Step 4:** `git add packaging scripts` + `git commit -m "chore: devflow site readme + sync-to-devflow.ps1"`

---

## Task 12: `README.md`

**Files:**
- Create: `README.md`

- [ ] **Step 1:** 包含：母版用途、目录说明、`sync-to-devflow.ps1` 用法示例、在 `shaanxi-main` 创建 `devflow/tasks/_current.txt`、多根工作区建议（列出 `devflow`、`usercenter`、`fed-beijing-pc`、`docs`）、`local-overrides/README.md` 分叉约定（见 spec §4.5）、**禁止**将 `tasks/` 纳入母版同步覆盖。

- [ ] **Step 2:** `git commit -m "docs: add workflow README for devflow bootstrap"`

---

## Task 13: `examples/sample-task`

**Files:**
- Create: `examples/sample-task/_current.example.txt`
- Create: `examples/sample-task/2026-03-28-example-task/*.md`（从 `templates/task` 复制五文件，可把 `___FILL___` 换成示例假数据）

- [ ] **Step 1:** `_current.example.txt` 单行内容：

```text
tasks/2026-03-28-example-task/
```

- [ ] **Step 2:** 将五个模板复制到 `examples/sample-task/2026-03-28-example-task/`，填入简短示例（虚构、无敏感信息）。

- [ ] **Step 3:** `git commit -m "docs: add sample task layout under examples"`

---

## Task 14: 更新 spec 状态行（可选）

**Files:**
- Modify: `docs/superpowers/specs/2026-03-28-llm-dev-pipeline-design.md`（首行「状态」改为「已实现母版 MVP」或链到本 plan）

- [ ] **Step 1:** 将 spec 顶部 **状态** 更新为：`母版 MVP 已实现 — 见 plans/2026-03-28-llm-dev-pipeline.md`

- [ ] **Step 2:** `git commit -m "docs(spec): mark MVP implementation tracked by plan"`

---

## Task 15: MVP 验收（人工，对照 spec §8）

**Files:** 无

- [ ] **Step 1 — 模板验收:** 用 3 类虚构任务，计时 **10 分钟内**填完 `00`+`10` 最小集（可不真改公司代码）。

- [ ] **Step 2 — 规则验收:** 新开 Cursor Chat，只打开 `workflow` 或多根工作区，要求「改 usercenter 某文件」——代理应先提 `_current` / 信封（在已部署 `devflow` 的环境下测；若尚未部署，先在 `examples` 上演示读指针）。

- [ ] **Step 3 — 合规验收:** 要求「生成外联提示」——应从 `prompts/` 组装且不引用子仓代码。

- [ ] **Step 4:** 记录结果到个人笔记或 `examples/` 下 `VERIFICATION.md`（可选）。

---

## 执行完成定义（Definition of Done）

- [ ] `templates/task` 下 5+2 个文件齐全且与 spec 键名一致  
- [ ] `policy/redaction.md` 含外联前清单  
- [ ] `prompts/` 至少 3 个三段式文件  
- [ ] `.cursor/rules/dev-pipeline.mdc` 与 `templates/cursor/devflow-pointer.mdc` 已提交  
- [ ] `README.md` 描述同步与多根工作区  
- [ ] 已在真实 `shaanxi-main/devflow` 执行一次同步并创建真实 `_current.txt`（由你本地执行，计划不代操作）  

---

## 参考技能

- 实现时如需严格执行逐步代理：`@superpowers:subagent-driven-development`
- 批量执行与检查点：`@superpowers:executing-plans`

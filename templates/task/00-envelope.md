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

最多 5 条（可删行，勿超过 5 条）。

- ___FILL___
- ___FILL___（可选）
- ___FILL___（可选）
- ___FILL___（可选）
- ___FILL___（可选）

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

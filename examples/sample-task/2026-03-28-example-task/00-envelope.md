# 任务信封

<!--
DEVFLOW_REQUIRED_KEYS: task_title, source_wecom, acceptance_one_liner, scope_in, scope_out, repos_branches, sensitivity
-->

> 示例任务（虚构，无敏感信息）

## task_title

示例：登录错误提示文案调整

## source_wecom

产品群，2026-03-28，需求摘要：登录失败时提示需更明确

## acceptance_one_liner

错误密码场景下用户可见提示包含「账号或密码错误」且不含技术细节

## scope_in

- 登录页错误提示文案

## scope_out

- 无

## 仓库与分支

| 仓库 | 分支 |
|------|------|
| usercenter | feature/login-msg |
| fed-beijing-pc | feature/login-msg |

## sensitivity

none

### 可选

- **due_date:** 2026-03-30
- **requester_role（脱敏）:** 产品
- **links_internal:** 见企微

## 阻塞问题列表

- 无

---

## 信封 30 秒自检（人工 / 规则降级时用）

- [x] `task_title` 已填且与企微口径一致（语义级）
- [x] `acceptance_one_liner` 可验证、非空话
- [x] `scope_in` / `scope_out` 已填（Out 可写「无」）
- [x] `仓库与分支` 表与当前检出分支一致（可增删行，**不必**两行都填）
- [x] `sensitivity` 已选；若含敏感域，外联已按 `policy/redaction.md` 脱敏

---

## 热修补录

若紧急热修：允许先改代码，**30 分钟内**补齐本文件与 `10-impact.md`。

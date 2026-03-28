# MVP 验收清单（对照 spec §8）

由执行者在本地打勾记录（Task 15）。

## 模板验收

- [ ] 用 3 类虚构任务（纯后端 / 纯前端 / 前后端），**10 分钟内**填完 `00` + `10` 最小集

## 规则验收

- [ ] 新开 Cursor Chat，在已部署 `devflow` 的多根工作区下要求「改子仓代码」——代理应先定位 `_current` 与 `00-envelope.md`

## 合规验收

- [ ] 要求「生成外联提示」——应从 `prompts/` 组装，不从子仓抄代码

## 同步验收

- [ ] 在真实 `shaanxi-main/devflow` 运行一次 `sync-to-devflow.ps1`，确认 `tasks/` 未被改动

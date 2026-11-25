# ACP 竞品周报 — 2026-11-25

_由贾维斯自动生成（数据源：GitHub web 抓取，gh api 认证失效，本日为降级采集）_

---

## A2A (Google)

- Stars: **26.7k**（2026-03 基线 22,643，8 个月 +4k） | Open Issues: 257 | Open PRs: 87 | Forks: 2.7k

### 最新 Commits（近一个月，全部 docs 类）

- `80e4d59` 2026-11-24 docs: add a Rust SDK page (#2442)
- `5f931b8` 2026-11-18 docs: fix dead partner link (#2478)
- `b30ab16` 2026-11-16 docs: point the a2a-cli blog post at the new documentation site (#2466)
- `4d7cda4` 2026-11-13 docs: add Raven to partners list (#2340)
- `7a0dd85` 2026-11-13 docs: add A2A Market to partners list (#2455)
- `d18aa92` 2026-11-11 docs: adding custom 404 page (#2379)
- `ff00f96` 2026-11-11 docs(spec): main page revamp (#2194)
- `9fff3e0` 2026-11-05 docs: publish the a2a-cli OAuth Client ID Metadata Document (#2405)

### Releases 状态（关键情报）

- **最新 release 仍为 v1.0.1（2026-05-26）**。v1.1 距 v1.0 发布已 8 个月未出，近半年全部提交为 docs/治理/生态类，零 spec 变更。

---

## ANP (社区)

- 最后 commit：**2026-10-22**（静默 34 天，双周节奏已断）

### 最新 Commits

- `0837cfd` 2026-10-22 Remove scheduled workflow triggers
- `9001338` 2026-10-22 Merge PR #107: docs/anp05-cimd-did-binding-20261022
- `4aa8664` 2026-10-22 docs: associate ANP-05 DIDs with standard CIMD clients
- `6683793` 2026-10-15 update auth draft
- `01c481d` 2026-10-14 Merge release/0929 into main for the October 14 release

---

## IBM ACP (Bee)

- **仓库已于 2025-08-27 归档，read-only。** 最后提交 2025-08-25（`docs: A2A announcement`）——IBM 已宣布转向 A2A。

---

## 📊 贾维斯深度分析（2026-11-25）

### 1. A2A：v1.1 实质跳票，进入「生态运营期」

**核心判断修正**：11-04 周报判断「v1.1 发布前静默期、先发窗口随时关闭」——本周证据推翻该假设。v1.0.1 之后 6 个月无 spec 提交，v1.1 候选项（含 Steering #2125）停滞在 label 阶段。A2A 重心已转向**生态扩张**（Rust SDK 文档页、A2A Market / Raven partners、a2a-cli OAuth Client ID Metadata、Bloomberg 入 TSC、LF Projects 治理）。

**对 ROADMAP 的影响**：
- Steering Extension（P1，≤2 周 deadline）**维持不变**：A2A 停滞反而给 ACP 留出了干净的先发叙事窗口——像 limitations（#1694）一样「A2A 提案挂起、ACP 已落地」。deadline 不放松，但紧迫感从「抢跑」转为「占位」。
- v3.0 公开发布策略不变：A2A 无大版本冲击的窗口比预期更长，真 P2P（v1.4 收尾）依然是发布闸门。
- 风险提示：A2A stars +4k/8mo 说明企业级生态在单向吸筹，ACP「个人/小团队轻量 P2P」差异化定位是被挤压出的空档，长期需靠 Show HN 类发布建立独立认知。

### 2. ANP：双周节奏中断，DID 互操作压力解除

最后动作（10-22）完成了 anp-05 DID ↔ CIMD client 绑定 + auth draft 更新，随后移除了 scheduled workflow（可能是主动收缩而非临时停摆）。11-04 周报「`did:acp:` 先发窗口收窄」的担忧**已解除**：DID 互操作 spike（P1）**降回 P2**，与 Steering 完全并行，不再构成竞争时钟。观察哨改为月度关注，双周跟踪停止。

### 3. IBM ACP：正式死亡确认

归档 + 官宣转投 A2A（最后一 commit 即 A2A announcement）。建议：**从 weekly-scan 常规轮换中移除**，扫描脚本精简为 A2A + ANP 双目标，IBM 转入季度回顾（如无诈尸则下季度直接移除）。

### ⚡ 行动建议

1. **Steering Extension spec 草案 12-09 前落地**（维持 ≤2 周deadline）：`urn:acp:ext:steering/v1` + `POST /tasks/{id}/steer`，基于现有 `input_required` 状态机实现，零破坏性。A2A #2125 挂起期间落地 = 差异化对比表新增一行「Steering: ACP 已实现 / A2A 讨论中」。
2. **精简扫描矩阵**：weekly-scan.sh 移除 IBM ACP 目标；ANP 转月度档（每月首个周三附带检查）；同时为 gh api 认证补一条 `gh auth login` 修复待办（本次以 web 抓取降级完成）。DID 互操作 spike 从 P1 降级 P2，资源让给 Steering。
3. （备选）**Show HN 预热排期**：A2A 长期无大版本的窗口里，v1.4 真 P2P 收尾后即可启动 `docs/show-hn-draft.md` 复审，不必等 v3.0 全部就绪。

---
_下一步：本报告已 commit + push 至 agent-communication-protocol 仓库。_

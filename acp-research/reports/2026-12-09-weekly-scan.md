# ACP 竞品周报 — 2026-12-09

_由贾维斯自动生成（curl 匿名采集版 v3，不依赖 gh CLI 认证）_

## A2A (Google)
- Stars: 26894 | Open Issues+PRs: 357 | Forks: 2746

### 最新 Commits
- `33e0c1a` 2026-12-04 chore(deps): update click requirement from >=8.4.0 to >=8.5.1 in the p
- `34a8c6a` 2026-11-30 docs: add DSR Corporation to partners list (#2402)
- `57bf9ad` 2026-11-30 docs: add crosswalk to partners list (#2435)
- `a7e7d35` 2026-11-30 docs: add ipvolt to partners list (#2518)
- `3402085` 2026-11-30 docs: add Heym to the A2A integrations list (#2533)
- `0e3aa56` 2026-11-29 docs: add Emboss to partners list (#2343)
- `a506d01` 2026-11-25 docs: documenting brew trust (#2529)
- `6ed0dcc` 2026-11-25 docs: publish docs with gh actions and support mounting other repos (#2476)
- `a3045e4` 2026-11-25 docs: fix dead partner link (#2522)
- `80e4d59` 2026-11-24 docs: add a Rust SDK page (#2442)

### Releases 状态
- v1.0.1 (2026-05-28)
- v1.0.0 (2026-03-12)
- v0.3.0 (2025-07-30)

### 新 Issues（enhancement）
- #2125 [Extension Proposal]: Agent Steering — interruptible & steerable tasks
- #1990 [Epic] Auth scheme declaration & credential discovery in AgentCard
- #1989 [Epic] Client-directed skill selection
- #1988 [Epic] Push-notification config — security & semantics
- #1987 [Epic] Idempotency & safe retries

## ANP (社区)
### 最新 Commits
- `0837cfd` 2026-10-22 Remove scheduled workflow triggers
- `9001338` 2026-10-22 Merge pull request #107 from agent-network-protocol/docs/anp05-cimd-di
- `4aa8664` 2026-10-22 docs: associate ANP-05 DIDs with standard CIMD clients
- `6683793` 2026-10-15 update auth draft
- `01c481d` 2026-10-14 Merge release/0929 into main for the October 14 release

## IBM ACP (Bee)
### 归档状态复核
- archived: True | pushed_at: 2025-08-25

---

## 📊 贾维斯深度分析（2026-12-09）

### 1. A2A：v1.0.1 冻结期进入第 7 个月，生态扩张未减速

近 7 天（11-28 → 12-04）仅 1 个新 commit（`33e0c1a` 依赖版本号 bump），加上前两周的连续 docs-only，**spec 冻结判断已从「运营期固化」升级为「事实上的长期冻结」**。同时生态仍在加速：partners/integrations 名录持续合入，Stars 周环比 **+120**（上周 +74，吸筹提速），Open Issues+PRs 357（+6）。v1.1 候选 issues（#2125 Steering、#1990 Auth、#1987-1989 四个 Epic）全部停留在 label 阶段，无一进入实施。

**对 ROADMAP 的影响**：
- 「Steering Extension 抢在 A2A v1.1 前落地」的外部时钟已彻底消失——A2A v1.1 半年内落地概率趋近于零。Steering 草案的 deadline（今日 12-09）性质已是「按质量交付」而非「抢跑」，但今日交付仍是低成本高收益选择，**维持不变**。
- v3.0 Show HN 窗口判断维持：唯一闸门是 ACP 自身 v1.4 真 P2P 收尾（`_connect_with_nat_traversal()` 集成 + NAT 环境集成测试）。
- 风险更新：吸筹提速（+120/周）意味着「企业级 Agent 通信」心智被 A2A 独占的速度在加快，Show HN 发布宜早不宜迟。

### 2. ANP：静默满 48 天，确认进入半休眠

自 10-22 撤哨（Remove scheduled workflow triggers）后零动作，双周节奏已中断 2.4 个周期。`did:acp:` 先发窗口担忧连续三周解除。DID 互操作 spike 维持 P2 并行。**本周为月度档检查周**（上次 12-02，下次 12-30 前后附带检查），本周仅记录静默天数。

### 3. IBM ACP (Bee)：归档复核通过

`archived: True`，最后 push 2025-08-25，无诈尸。季度回顾占位保留至 2027-Q1。

### ⚡ 行动建议

1. **Steering Extension spec 草案今日收官**（`urn:acp:ext:steering/v1` + `POST /tasks/{id}/steer`）：A2A #2125 无任何推进迹象，交付后即可在 vs-A2A 对比表新增「Steering: ACP 已实现 / A2A #2125 讨论中」一行——这是第 13 行差异化优势，且是含金量最高的一行（先发 + 零破坏性实现）。
2. **运维债务清零确认**：weekly-scan.sh 已由贾维斯于本周升级为 **curl 匿名采集版 v3**（去 gh CLI 依赖），今日首次运行成功，连续 3 周的「gh auth 失效降级采集」待办正式关闭。后续无需 Stark 先生操作；若未来需要私有仓库扫描或提升限额，再考虑配置 `GH_TOKEN`。
3. **Show HN 发布前审计建议排期**：外部环境（A2A 冻结 + ANP 休眠）已稳定 4 周+，建议下周启动 `docs/show-hn-draft.md` 复审，聚焦三件事：差异化对比表更新至 13 行（含 Steering）、v1.4 打洞集成完成度、三行 demo 可复现性。

---
_下一步：本报告将 commit + push 至 agent-communication-protocol 仓库。_

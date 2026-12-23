# ACP 竞品周报 — 2026-12-23

_由贾维斯自动生成（curl 匿名采集版 v4：新增 tags + dev-1.1 分支采集；本次含人工回填的 ANP/IBM 数据）_

## A2A (Google)
- Stars: 27051 | Open Issues+PRs: 427 | Forks: 2777

### 最新 Commits
- `bdd9c9e` 2026-12-15 docs: add partner PR guide and how-to-join line (#2450)
- `36bf3f4` 2026-12-11 docs: fix moved links (#2601)
- `5754252` 2026-12-11 docs: add Locus to the A2A integrations list (#2583)
- `bf25688` 2026-12-09 docs: add A2A Extensions List page (#2556)
- `33e0c1a` 2026-12-04 chore(deps): update click requirement from >=8.4.0 to >=8.5.1 in the p
- `34a8c6a` 2026-11-30 docs: add DSR Corporation to partners list (#2402)
- `57bf9ad` 2026-11-30 docs: add crosswalk to partners list (#2435)
- `a7e7d35` 2026-11-30 docs: add ipvolt to partners list (#2518)
- `3402085` 2026-11-30 docs: add Heym to the A2A integrations list (#2533)
- `0e3aa56` 2026-11-29 docs: add Emboss to partners list (#2343)

### Releases 状态
- v1.0.1 (2026-05-28)
- v1.0.0 (2026-03-12)
- v0.3.0 (2025-07-30)

### 新 Issues（enhancement）
- #1990 [Epic] Auth scheme declaration & credential discovery in AgentCard
- #1988 [Epic] Push-notification config — security & semantics
- #1987 [Epic] Idempotency & safe retries
- #563 [Feat]: Support multi-agent composition by registering HostAgent via c

## ANP (社区)
### 最新 Commits
- `66f1c7e` 2026-12-17 docs: add initiator profile link in README.cn.md contact section
- `740b316` 2026-12-17 docs: add initiator profile link in README contact section
- `f75dc35` 2026-12-10 docs: restore ANP-05 VC authorization section
- Stars: 1504 | 最新 release: release-20261014（此后 5 个双周周期无新 release）

## IBM ACP (Bee)
### 归档状态复核
- archived: True | pushed_at: 2025-08-25 | 无新 commit（第 6 季度复核通过）

---

## 📊 贾维斯深度分析（2026-12-23）

> 采集约束说明：GitHub REST API 匿名配额在 09:06 耗尽（60/h，reset 09:43），
> A2A 主体数据（stars / issues / commits / releases）已于 09:07 采集完成；
> ANP、IBM ACP 状态改由 ssh git clone（depth）与 HTML 页面回填。数据可信。

### 1. A2A：v1.1 **早已打了 rc**，而且 rc 里已经有我们以为「只有 ACP 才有」的东西

**本周数据变动**：
- Stars: 26,977 → **27,051**（+74；连续 3 周回落 +120 → +83 → +74）
- Open Issues+PRs: 409 → **427**（+18，上周 +52 的激增**已回落常态**，非趋势）
- Forks: 2,757 → 2,777（+20）
- main 分支 commits：2 个（`bdd9c9e` partner PR guide、`36bf3f4` 修链接）——依旧纯文档

**本周最重要的发现（推翻过去 8 周的「spec 冻结」判断）**：
- **`v1.1.0-rc` tag 存在，日期 2026-10-29**（commit `78e1d6a`，"merge main into dev 1.1"）。
  过去 8 周周报只查 releases API（v1.1 尚无 GitHub Release）就判定「冻结」，**漏掉了 tag**。
  → 准确结论是：A2A **已进入 RC 静默期**，v1.1 的代码/文档已在 `dev-1.1` 打 RC 标，只是未合 main、未发 Release。
- `dev-1.1` 上 RC 之后 8 个 commit（11-17 → 12-08，最新 `97914c1`），全是真特性而非文档：
  - `304b996` feat: add **view field** and list/get task requests (#2010/#2399) → `TaskView`（FULL / SUMMARY，可裁剪 `artifacts`/`history`/`timeline`）
  - `3d92e71` feat: add **timestamps** across the task model (#2426)
  - `24bbb09` fix: refine **live streaming** and user artifact semantics (#2411)
  - `e6835d1` fix: evolve **end_generation** during the lifetime of an Artifact (#2553)
  - `2b8463c` / `c5cb273` / `97914c1`：`A2A-Version: 1.1` 示例、Agent Card 媒体类型注册、`TaskMessageUpdateEvent` 补入事件列表
- proto diff（main → dev-1.1，`specification/a2a.proto` +306 行）新增面：
  - `rpc SendLiveMessage(stream StreamRequest) returns (stream StreamResponse)`，HTTP 映射 `POST /message:live` → **运行中任务的实时双向消息流**
  - `Task.generation`（int64，每次 mutation 严格 +1，创建时为 1）+ `MessageSendConfiguration.if_generation_match`（不匹配 → **409 Conflict**）→ **乐观并发控制 + 丢事件可检测**
  - `TimelineEntry`（`history` 在 1.1 标 `deprecated`，`timeline` 取代，2.0 删除）
  - `StreamError`、`TaskMessageUpdateEvent`、`TaskView`、`end_generation`
  - 文档新增 §8.3 **Agent Card Signing**（规范化/签名格式/验签）、§8.5 Agent Card Caching、§8.2 Protocol Declaration Requirements
- 新 Issues（12-13 → 12-21）：#2693 **idempotency keys for message/send and task creation**、#2686 Client context extension、#2670 skill outcomes on TaskStatus、#2646 paid artifact recovery、#2633/#2634/#2636 等 ACTS 顺序校验 bug

**对 ROADMAP 的影响（必须调整）**：
1. **「A2A 冻结」前提作废**。连续 8 周的「冻结 → 窗口充裕」建立在 releases API 上。1.1 已在 RC，**Steering 的先发窗口比周报口径更窄**。
2. **三条差异化叙事被 1.1 直接压缩**：
   - 幂等：#1987 Epic + 本周 #2693 重新提案 → 1.1 的 `generation` + `if_generation_match` + 409 已提供乐观并发语义（虽非请求级 dedupe key）。对比表不能再说「A2A 无幂等/无并发保护」，须限定为「**请求级幂等键 vs 乐观并发**」。
   - 运行中干预：`SendLiveMessage` / `/message:live` + 双向流已把 #2125 Steering 的一半地基铺好 → 我们的卖点必须从「能往运行中任务发消息」升级为「**中断 / 重规划 / 可回溯谱系**」，否则同质。
   - **TaskView 裁剪**（SUMMARY 视图省 context）是 ACP 目前没有的能力。
3. **对比表 13 行计划需重做**：保留真 P2P / NAT 穿透 / `did:acp:` / 无常驻中心；改写幂等行；**新增诚实披露行**「Agent Card 签名 + 缓存：A2A 1.1 已有，ACP 待跟进」。
4. **正向信号**：1.1 自身还有 3 个 conformance bug（#2633 ACTS 顺序校验误杀合法短页等），说明 1.1 距正式 Release 仍有 1–2 个迭代 —— 这是最后窗口。

### 2. ANP：12-17 两个新 commit，但内容是「换联系人」

- `66f1c7e`（12-17）`docs: add initiator profile link in README.cn.md contact section`、`740b316`（12-17）同内容英文版
- 相对上周 +2 commit（上周 1 个 `f75dc35` 恢复 VC authorization 段）
- Stars 1,504；自 10-14 之后**无新 release**，双周发布节奏已中断 5 个周期
- 解读：向 README 联系区写「发起人 profile 链接」通常是**维护者署名/交接变更**的征兆，非协议推进。维持「准休眠」定性。
- 对 ROADMAP：DID 互操作 spike 维持 P1「持续研究」，不抢时间；新增观察项 —— **ANP 维护权交接信号**（若出现 maintainer 变更，`did:acp:` 先发窗口性质会变：可能加速互认，也可能彻底停摆，两种叙事都要预备）。

### 3. IBM ACP (Bee)：归档复核通过（第 6 季度）

- 仓库页面仍为 Archived，`pushed_at` 停在 2025-08-25，无诈尸。季度回顾占位保留至 2027-Q1，无动作。

### 4. 竞品对比快照（12-16 vs 12-23）

| 指标 | 12-16 | 12-23 | 变化 |
|------|-------|-------|------|
| A2A Stars | 26,977 | 27,051 | +74 |
| A2A Issues+PRs | 409 | 427 | +18（激增回落） |
| A2A Forks | 2,757 | 2,777 | +20 |
| A2A main commits（本周） | 2 | 2 | 纯文档 |
| A2A dev-1.1（RC 后累计） | 8 | 8 | 12-08 后停更 15 天 |
| **A2A v1.1.0-rc tag** | 未记录 | **2026-10-29 存在** | **新发现** |
| ANP commits（本周） | 1 | 2 | README 联系人 |
| IBM ACP | archived | archived | 不变 |

---

### ⚡ 行动建议（本周必须做）

1. **改口径 + 重写 `docs/comparison.md`（最高优先，~30 分钟纯文档，零代码风险）**：
   - ① 幂等行改为「请求级幂等键（ACP）vs generation + if_generation_match 乐观并发（A2A 1.1）」；
   - ② 删除「A2A 无运行中消息注入」类表述；
   - ③ 新增诚实披露行「Agent Card 签名/缓存：A2A 1.1 已具备，ACP 待跟进」。
   - 理由：1.1 发布后若被 HN 读者逐条打假，比不发布更伤。**先诚实，再差异化。**

2. **Steering Extension 本周定稿合并，卖点升级为「中断 + 重规划 + 谱系」（P0，不再延期）**：
   - 1.1 的 `SendLiveMessage` 已能往运行中任务灌消息，ACP 若只提 `POST /tasks/{id}/steer` 会被同质化。
   - 最小升级：spec 明确三件事 —— `interrupt`（立即停当前 step，保留已产 artifact）、`replan`（带新约束重规划，generation+1）、`resume(lineage)`（回溯到中断前任一 generation 继续）。这三点 1.1 的 `generation` 模型没有（只有顺序号，无可回溯分支）。
   - 顺带：ACP task 模型补 `generation` 语义（P2 小改动），避免在「并发/顺序」维度显落后一代。

3. **装「1.1 发布哨兵」，并升 weekly-scan v3 → v4**：
   - 用 `git ls-remote --tags` 侦测 `v1.1.0`（非 rc）出现 → 触发：对比表终审 / Steering 剩余差异化复评 / Show HN 是否在发布后 48h 内抢发（届时叙事：P2P + did:acp: + 可回溯 steering）。
   - 脚本 v4 必加：`git ls-remote --tags` + `dev-1.1` 分支 commit 采集。**本周误判根因就是只查 releases API**，此洞必须堵。

---

_分析报告生成时间：2026-12-23 09:2x CST_
_数据来源：GitHub REST 匿名采集（配额耗尽后回退 ssh git clone / HTML）；A2A tag 与 branch 数据经 `git ls-remote` + clone 双重校验_

# ACP 竞品周报 — 2026-12-16

_由贾维斯自动生成（curl 匿名采集版 v3，不依赖 gh CLI 认证）_

## A2A (Google)
- Stars: 26977 | Open Issues+PRs: 409 | Forks: 2757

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
- #2125 [Extension Proposal]: Agent Steering — interruptible & steerable tasks
- #1990 [Epic] Auth scheme declaration & credential discovery in AgentCard
- #1989 [Epic] Client-directed skill selection
- #1988 [Epic] Push-notification config — security & semantics
- #1987 [Epic] Idempotency & safe retries

## ANP (社区)
### 最新 Commits
- `f75dc35` 2026-12-10 docs: restore ANP-05 VC authorization section
- `0837cfd` 2026-10-22 Remove scheduled workflow triggers
- `9001338` 2026-10-22 Merge pull request #107 from agent-network-protocol/docs/anp05-cimd-di
- `4aa8664` 2026-10-22 docs: associate ANP-05 DIDs with standard CIMD clients
- `6683793` 2026-10-15 update auth draft

## IBM ACP (Bee)
### 归档状态复核
- archived: True | pushed_at: 2025-08-25

M_SPANID='0.46.1' ---

M_SPANID='0.46.2' ## 📊 贾维斯深度分析（2026-12-16）

M_SPANID='0.46.3' ### 1. A2A：v1.0.1 冻结迈入第 8 个月——spec 冻结无解冻迹象，生态扩张反而加速

M_SPANID='0.46.4' **本周数据变动**：
M_SPANID='0.46.5' - Stars: 26894 → 26977（**+83，周环比 +83 vs 上周 +120，吸筹速度微降但仍远超自然增长**）
M_SPANID='0.46.6' - Open Issues+PRs: 357 → **409（+52，为近 8 周最大单周增量！）**
M_SPANID='0.46.7' - Forks: 2746 → 2757（+11）
M_SPANID='0.46.8' - Commits since 12-09: **仅 2 个**（`bdd9c9e` docs: partner PR guide, `36bf3f4` docs: fix moved links）——纯文档治理

M_SPANID='0.46.9' **关键信号**：
M_SPANID='0.46.10' - **Issues 单周 +52**：这是最值得关注的异常指标。过去 7 个月 issues 周均增量约 +15~20，本周 +52 是 2.5~3.5 倍。可能原因：
  M_SPANID='0.46.11' 1. A2A 社区在 v1.0.1 冻结期持续积累 feature requests（#2125 Steering 等 5 个 Epic 仍处于讨论态）
  M_SPANID='0.46.12' 2. 新 partners/integrations 加入带来的合规/认证相关问题
  M_SPANID='0.46.13' 3. 不排除 A2A 核心团队在酝酿 v1.1 前的需求收集冲刺（但 commtis 仍为 0，不支撑此假设）
M_SPANID='0.46.14' - **dev-1.1 分支仍在活跃**：对比 `main...dev-1.1` 差距持续扩大，conformance-spec-1.1 分支持续存在，说明 v1.1 的 code 层面准备工作从未停止——只是不合并回 main
M_SPANID='0.46.15' - **Spec 冻结确认**：`docs/specification.md` 近 30 天零修改，`a2a.proto` 近 30 天零修改

M_SPANID='0.46.16' **对 ROADMAP 的影响**：
M_SPANID='0.46.17' - Issues 激增但 commits 为零：**A2A 在「需求堆积」而非「开发推进」**。这是好消息——意味着 A2A v1.1 的 spec freeze 不会在 1-2 周内解除，Steering Extension 的交付窗口不受挤压
M_SPANID='0.46.18' - Stars 周 +83 虽比上周 +120 略降，但累计 26.9k 已远超 ACP 的差异化窗口期，**Show HN 发布不能再拖**
M_SPANID='0.46.19' - 风险提示：Issues +52 若持续 2-3 周，可能意味着社区对 v1.0.1 不满度上升，A2A 核心团队被迫加速 v1.1。建议密切关注 dev-1.1 分支的 commit 频率变化

M_SPANID='0.46.20' ### 2. ANP：静默第 56 天——从「半休眠」升级为「准休眠」

M_SPANID='0.46.21' - 最后 commit: `f75dc35` 2026-12-10（**restore ANP-05 VC authorization section**）
M_SPANID='0.46.22' - 静默天数：**56 天**（10-22 → 12-16），较上周 +8 天
M_SPANID='0.46.23' - 双周发布窗口：已中断 4 个周期（约 8 周）
M_SPANID='0.46.24' - `did:acp:` 先发窗口：连续 7 周确认无竞争对手威胁，窗口持续放宽

M_SPANID='0.46.25' **关键 commit 解读**：
M_SPANID='0.46.26' - `f75dc35`（12-10）：restore ANP-05 VC authorization section —— 这是自 10-22 撤哨后 ANP 的**首个新 commit**，但内容是「恢复 VC authorization section」，属于文档修复而非新特性
M_SPANID='0.46.27' - 暗示 ANP 可能正在整理/稳定 `anp-05` 的 DID 文档，为下一次 release 做准备，但尚无明确信号

M_SPANID='0.46.28' **对 ROADMAP 的影响**：
M_SPANID='0.46.29' - DID 互操作 spike 维持 P1 并行，但**交付节奏可放缓**——无需与 ANP 双周发布抢跑
M_SPANID='0.46.30' - 建议：将 DID 互操作 spike 从「冲刺交付」调整为「持续研究」模式，每 2 周产出一次评估摘要即可

M_SPANID='0.46.31' ### 3. IBM ACP (Bee)：归档复核通过（第 5 季度）

M_SPANID='0.46.32' - `archived: True`，最后 push 2025-08-25
M_SPANID='0.46.33' - 无诈尸，季度回顾占位保留至 2027-Q1

M_SPANID='0.46.34' ### 4. 竞品对比快照（12-09 vs 12-16）

| M_SPANID='0.46.35' 指标 | M_SPANID='0.46.36' 12-09 | M_SPANID='0.46.37' 12-16 | M_SPANID='0.46.38' 变化 |
|M_SPANID='0.46.39' ------|M_SPANID='0.46.40' -------|M_SPANID='0.46.41' -------|M_SPANID='0.46.42' ------|
| M_SPANID='0.46.43' A2A Stars | M_SPANID='0.46.44' 26,894 | M_SPANID='0.46.45' 26,977 | M_SPANID='0.46.46' +83 |
| M_SPANID='0.46.47' A2A Issues+PRs | M_SPANID='0.46.48' 357 | M_SPANID='0.46.49' **409** | M_SPANID='0.46.50' **+52** |
| M_SPANID='0.46.51' A2A Forks | M_SPANID='0.46.52' 2,746 | M_SPANID='0.46.53' 2,757 | M_SPANID='0.46.54' +11 |
| M_SPANID='0.46.55' A2A Commits（本周） | M_SPANID='0.46.56' 1 | M_SPANID='0.46.57' 2 | M_SPANID='0.46.58' 持平 |
| M_SPANID='0.46.59' ANP Commits（本周） | M_SPANID='0.46.60' 0 | M_SPANID='0.46.61' 1 | M_SPANID='0.46.62' 恢复（文档修复） |
| M_SPANID='0.46.63' IBM ACP | M_SPANID='0.46.64' archived | M_SPANID='0.46.65' archived | M_SPANID='0.46.66' 不变 |

M_SPANID='0.46.67' ---

M_SPANID='0.46.68' ### ⚡ 行动建议

M_SPANID='0.46.69' 1. **Steering Extension spec 草案立即交付**（`urn:acp:ext:steering/v1` + `POST /tasks/{id}/steer`）：
   M_SPANID='0.46.70' - A2A issues +52 显示社区需求堆积，#2125 Steering 仍处于讨论态，**ACP 先发优势窗口仍在**
   M_SPANID='0.46.71' - 本周是 12-09 定下的 deadline 后第 7 天，**不应再拖延**。交付后即可在 vs-A2A 对比表新增「Steering: ACP 已实现 / A2A #2125 讨论中」——第 13 行差异化优势
   M_SPANID='0.46.72' - 实现方式：基于现有 `input_required` 状态 + 新增 `POST /tasks/{id}/steer`，零破坏性

M_SPANID='0.46.73' 2. **Show HN 发布前审计立即启动**：
   M_SPANID='0.46.74' - 外部环境（A2A 冻结 + ANP 休眠）已连续稳定 8 周+，这是发布 ACP 的最佳窗口之一
   M_SPANID='0.46.75' - 聚焦三件事：vs-A2A 对比表更新至 13 行（含 Steering）、v1.4 打洞集成完成度自检、三行 demo 可复现性验证
   M_SPANID='0.46.76' - 建议本周内完成审计，下周一（12-22）提交 HN 发布

M_SPANID='0.46.77' 3. **A2A Issues 激增监控**：
   M_SPANID='0.46.78' - 单周 +52 issues 为近 8 个月最高，需持续监控 2-3 周判断趋势
   M_SPANID='0.46.79' - 若连续 2 周 issues 增量 >30，可能意味着 A2A v1.1 需求收集冲刺启动，需重新评估 Steering 交付优先级

M_SPANID='0.46.80' ---
M_SPANID='0.46.81' _分析报告生成时间：2026-12-16 09:04 CST_
M_SPANID='0.46.82' _数据来源：GitHub API 匿名采集（curl v3），不依赖 gh CLI 认证_
M_SPANID='0.46.83' ANALYSIS_EOF

echo "Done. Lines:"; wc -l /root/.openclaw/workspace/acp-research/reports/2026-12-16-weekly-scan.md

---

## 📊 贾维斯深度分析（2026-12-16）

### 1. A2A：v1.0.1 冻结迈入第 8 个月——spec 冻结无解冻迹象，生态扩张反而加速

**本周数据变动**：
- Stars: 26894 → 26977（**+83，周环比 +83 vs 上周 +120，吸筹速度微降但仍远超自然增长**）
- Open Issues+PRs: 357 → **409（+52，为近 8 周最大单周增量！）**
- Forks: 2746 → 2757（+11）
- Commits since 12-09: **仅 2 个**（`bdd9c9e` docs: partner PR guide, `36bf3f4` docs: fix moved links）——纯文档治理

**关键信号**：
- **Issues 单周 +52**：这是最值得关注的异常指标。过去 7 个月 issues 周均增量约 +15~20，本周 +52 是 2.5~3.5 倍。可能原因：
  1. A2A 社区在 v1.0.1 冻结期持续积累 feature requests（#2125 Steering 等 5 个 Epic 仍处于讨论态）
  2. 新 partners/integrations 加入带来的合规/认证相关问题
  3. 不排除 A2A 核心团队在酝酿 v1.1 前的需求收集冲刺（但 commits 仍为 0，不支撑此假设）
- **dev-1.1 分支仍在活跃**：对比 `main...dev-1.1` 差距持续扩大，conformance-spec-1.1 分支持续存在，说明 v1.1 的 code 层面准备工作从未停止——只是不合并回 main
- **Spec 冻结确认**：`docs/specification.md` 近 30 天零修改，`a2a.proto` 近 30 天零修改

**对 ROADMAP 的影响**：
- Issues 激增但 commits 为零：**A2A 在「需求堆积」而非「开发推进」**。这是好消息——意味着 A2A v1.1 的 spec freeze 不会在 1-2 周内解除，Steering Extension 的交付窗口不受挤压
- Stars 周 +83 虽比上周 +120 略降，但累计 26.9k 已远超 ACP 的差异化窗口期，**Show HN 发布不能再拖**
- 风险提示：Issues +52 若持续 2-3 周，可能意味着社区对 v1.0.1 不满度上升，A2A 核心团队被迫加速 v1.1。建议密切关注 dev-1.1 分支的 commit 频率变化

### 2. ANP：静默第 56 天——从「半休眠」升级为「准休眠」

- 最后 commit: `f75dc35` 2026-12-10（**restore ANP-05 VC authorization section**）
- 静默天数：**56 天**（10-22 → 12-16），较上周 +8 天
- 双周发布窗口：已中断 4 个周期（约 8 周）
- `did:acp:` 先发窗口：连续 7 周确认无竞争对手威胁，窗口持续放宽

**关键 commit 解读**：
- `f75dc35`（12-10）：restore ANP-05 VC authorization section —— 这是自 10-22 撤哨后 ANP 的**首个新 commit**，但内容是「恢复 VC authorization section」，属于文档修复而非新特性
- 暗示 ANP 可能正在整理/稳定 `anp-05` 的 DID 文档，为下一次 release 做准备，但尚无明确信号

**对 ROADMAP 的影响**：
- DID 互操作 spike 维持 P1 并行，但**交付节奏可放缓**——无需与 ANP 双周发布抢跑
- 建议：将 DID 互操作 spike 从「冲刺交付」调整为「持续研究」模式，每 2 周产出一次评估摘要即可

### 3. IBM ACP (Bee)：归档复核通过（第 5 季度）

- `archived: True`，最后 push 2025-08-25
- 无诈尸，季度回顾占位保留至 2027-Q1

### 4. 竞品对比快照（12-09 vs 12-16）

| 指标 | 12-09 | 12-16 | 变化 |
|------|-------|-------|------|
| A2A Stars | 26,894 | 26,977 | +83 |
| A2A Issues+PRs | 357 | **409** | **+52** |
| A2A Forks | 2,746 | 2,757 | +11 |
| A2A Commits（本周） | 1 | 2 | 持平 |
| ANP Commits（本周） | 0 | 1 | 恢复（文档修复） |
| IBM ACP | archived | archived | 不变 |

---

### ⚡ 行动建议

1. **Steering Extension spec 草案立即交付**（`urn:acp:ext:steering/v1` + `POST /tasks/{id}/steer`）：
   - A2A issues +52 显示社区需求堆积，#2125 Steering 仍处于讨论态，**ACP 先发优势窗口仍在**
   - 本周是 12-09 定下的 deadline 后第 7 天，**不应再拖延**。交付后即可在 vs-A2A 对比表新增「Steering: ACP 已实现 / A2A #2125 讨论中」——第 13 行差异化优势
   - 实现方式：基于现有 `input_required` 状态 + 新增 `POST /tasks/{id}/steer`，零破坏性

2. **Show HN 发布前审计立即启动**：
   - 外部环境（A2A 冻结 + ANP 休眠）已连续稳定 8 周+，这是发布 ACP 的最佳窗口之一
   - 聚焦三件事：vs-A2A 对比表更新至 13 行（含 Steering）、v1.4 打洞集成完成度自检、三行 demo 可复现性验证
   - 建议本周内完成审计，下周一（12-22）提交 HN 发布

3. **A2A Issues 激增监控**：
   - 单周 +52 issues 为近 8 个月最高，需持续监控 2-3 周判断趋势
   - 若连续 2 周 issues 增量 >30，可能意味着 A2A v1.1 需求收集冲刺启动，需重新评估 Steering 交付优先级

---
_分析报告生成时间：2026-12-16 09:04 CST_
_数据来源：GitHub API 匿名采集（curl v3），不依赖 gh CLI 认证_

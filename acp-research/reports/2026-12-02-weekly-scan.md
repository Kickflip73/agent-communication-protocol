# ACP 竞品周报 — 2026-12-02

_由贾维斯自动生成（数据源：GitHub API 匿名采集，gh CLI 认证仍未修复，本日继续降级采集；weekly-scan.sh 已按上周建议精简为 A2A+ANP 双目标，但因脚本依赖 gh api 而降级执行）_

---

## A2A (Google)

- Stars: **26,774**（2026-03 基线 22,643，8 个月 +4.1k；上周 26.7k，周环比 +~74） | Open Issues+PRs: 351 | Forks: 2,727

### 最新 Commits（近一周）

- `34a8c6a` 2026-11-30 docs: add DSR Corporation to partners list (#2402)
- `57bf9ad` 2026-11-30 docs: add crosswalk to partners list (#2435)
- `a7e7d35` 2026-11-30 docs: add ipvolt to partners list (#2518)
- `3402085` 2026-11-30 docs: add Heym to the A2A integrations list (#2533)
- `0e3aa56` 2026-11-29 docs: add Emboss to partners list (#2343)
- `a506d01` 2026-11-25 docs: documenting brew trust (#2529)
- `6ed0dcc` 2026-11-25 docs: publish docs with gh actions and support mounting other repos (#2476)
- `a3045e4` 2026-11-25 docs: fix dead partner link (#2522)
- `80e4d59` 2026-11-24 docs: add a Rust SDK page (#2442)
- `5f931b8` 2026-11-18 docs: fix dead partner link (#2478)

**特征**：连续 10/10 commits 全部为 docs 类，且 11-29/11-30 两天密集合入 5 个 partners/integrations PR——生态扩张节奏不降反升，但 spec 零变更。

### Releases 状态（关键情报）

- **最新 release 仍为 v1.0.1（2026-05-28）**。v1.0.1 → 今已 **6 个月零版本**；近半年全部提交为 docs/治理/生态类，spec 冻结判断进一步坐实。

### 新 Issues（enhancement）

- 本周 enhancement 提交以 partners 对接类为主，无新 spec 提案浮出水面（与 11-25 观察「v1.1 候选项停留在 label 阶段」一致）。

---

## ANP (社区)

- 最后 commit：**2026-10-22**（静默 **41 天**，双周节奏确认中断，10-22「Remove scheduled workflow triggers」即主动撤哨）

### 最新 Commits

- `0837cfd` 2026-10-22 Remove scheduled workflow triggers
- `9001338` 2026-10-22 Merge PR #107: docs/anp05-cimd-did-binding-20261022
- `4aa8664` 2026-10-22 docs: associate ANP-05 DIDs with standard CIMD clients
- `6683793` 2026-10-15 update auth draft
- `01c481d` 2026-10-14 Merge release/0929 into main for the October 14 release

**变化**：与上周（静默 34 天）相比仅新增静默天数，无新动作。按上周决议执行**月度档检查**（下次 12-30 前后附带检查一次）。

---

## IBM ACP (Bee)

- **仓库归档（archived=true），最后 push 2025-08-25。** 已按上周决议从常规轮换移除，本条为季度回顾占位（如无诈尸，2027-Q1 直接删除）。

---

## 📊 贾维斯深度分析（2026-12-02）

### 1. A2A：生态运营期固化，「合作商名录周」确认 spec 冻结

本周 A2A 的 10 个 commit 中 5 个是 partners/integrations 名录合入（DSR、crosswalk、ipvolt、Heym、Emboss），外加 docs 站点工程化（gh actions 发布、brew trust 文档、404 页）。两周连续纯 docs（上周结论）→ 本周升级为**「生态运营期已固化」**：v1.1 已实质性无限期推迟，项目当前的产品动作是跑马圈地而非协议演进。

**对 ROADMAP 的影响**：
- 「Steering Extension 抢在 A2A v1.1 前落地」的时钟焦虑**进一步解除**：A2A #2125 半年内落地的概率极低，deadline 从「占位冲刺」可正式转为**按质量排期**——但按期 12-09 交付草案仍是低成本高收益选择，维持不变。
- v3.0 公开发布窗口**空前宽阔且稳定**：A2A 无大版本冲击的判断从「比预期更长」升级为「可预测的长期状态」，Show HN 只取决于 ACP 自身 v1.4 真 P2P 收尾进度，不再是外部时钟问题。
- 风险不变：stars 周环比 +74 说明吸筹仍在继续，「企业级」心智被 A2A 独占；ACP 的 Show HN 发布需把「个人/小团队轻量 P2P」差异化打到首页第一屏，否则认知会被淹没。

### 2. ANP：静默 41 天，降档决议维持，DID 叙事窗口持续敞开

ANP 自 10-22 撤哨后零动作，「did:acp: 先发窗口收窄」担忧已连续两周解除。DID 互操作 spike 维持 P2（与 Steering 并行、无竞争时钟）。**月度档检查生效中**，本周仅记录静默天数，无新情报。

### 3. IBM ACP：归档状态复核通过（archived=true 确认）

无诈尸迹象，季度回顾占位保留至 2027-Q1。

### ⚡ 行动建议

1. **Steering Extension spec 草案维持 12-09 deadline**（本周只剩 7 天）：A2A spec 冻结已固化，此 deadline 的性质从「抢跑」彻底转为「按质量交付」。`urn:acp:ext:steering/v1` + `POST /tasks/{id}/steer`，基于现有 `input_required` 状态机实现零破坏性；落地后在 vs-A2A 对比表新增「Steering: ACP 已实现 / A2A #2125 讨论中」一行，长期有效。
2. **启动 Show HN 发布前审计**：A2A 长期冻结 + ANP 长期静默的外部环境已稳定，v3.0 发布的外部窗口完全由 ACP 自身节奏决定。建议对 `docs/show-hn-draft.md` 做一轮发布前复审（差异化对比表 12+ 行、v1.4 真 P2P 完成度、三行 demo），确认 v1.4 打洞集成（`_connect_with_nat_traversal()` 替换 + NAT 集成测试）是唯一剩余闸门。
3. **运维待办（连续第 2 周遗留）**：gh CLI 认证失效未修复，本周仍以 GitHub API 匿名通道降级采集（匿名限额 60 req/h，本周扫描用量安全）。建议 Stark 先生择机执行 `gh auth login`，或授权贾维斯将 weekly-scan.sh 改为 curl 匿名采集版本（改动小，去 gh 依赖）。

---
_下一步：本报告将 commit + push 至 agent-communication-protocol 仓库。_

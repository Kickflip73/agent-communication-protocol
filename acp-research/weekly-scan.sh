#!/bin/bash
# ACP 竞品周报自动生成脚本（v3: curl 匿名采集版，去 gh 依赖）
# 每周三 09:00 由 cron 触发
# 输出：acp-research/reports/YYYY-MM-DD-weekly-scan.md

set -uo pipefail

REPO_DIR="/root/.openclaw/workspace"
DATE=$(date +%Y-%m-%d)
REPORT_FILE="$REPO_DIR/acp-research/reports/$DATE-weekly-scan.md"

api() {
  # curl 匿名调用 GitHub API，失败时输出空并继续
  curl -sf -m 20 -H "Accept: application/vnd.github+json" "$1" || echo "[]"
}

mkdir -p "$REPO_DIR/acp-research/reports"

{
echo "# ACP 竞品周报 — $DATE"
echo ""
echo "_由贾维斯自动生成（curl 匿名采集版 v4：新增 tags + dev 分支采集，避免再次误判「spec 冻结」）_"
echo ""

# ——— A2A ———
echo "## A2A (Google)"
api "https://api.github.com/repos/a2aproject/A2A" | python3 -c "
import json,sys
try:
    d=json.load(sys.stdin)
    print(f\"- Stars: {d['stargazers_count']} | Open Issues+PRs: {d['open_issues_count']} | Forks: {d['forks_count']}\")
except Exception as e:
    print(f'- (repo 信息采集失败: {e})')
"
echo ""
echo "### 最新 Commits"
api "https://api.github.com/repos/a2aproject/A2A/commits?per_page=10" | python3 -c "
import json, sys
try:
    commits = json.load(sys.stdin)
    for c in commits:
        print(f'- \`{c[\"sha\"][:7]}\` {c[\"commit\"][\"author\"][\"date\"][:10]} {c[\"commit\"][\"message\"].splitlines()[0][:70]}')
except Exception:
    print('- (无法获取)')
"
echo ""
echo "### Tags 状态（v4 新增：releases API 会漏 rc tag，必须查 tags）"
api "https://api.github.com/repos/a2aproject/A2A/tags?per_page=5" | python3 -c "
import json, sys
try:
    tags = json.load(sys.stdin)
    if isinstance(tags, list) and tags:
        for t in tags:
            print(f'- {t[\"name\"]}')
    else:
        print('- (无法获取 tags)')
except Exception:
    print('- (无法获取 tags)')
"
echo ""
echo "### dev-1.1 分支最新 Commits（v4 新增：main 冻结时 spec 改动都在这里）"
api "https://api.github.com/repos/a2aproject/A2A/commits?sha=dev-1.1&per_page=8" | python3 -c "
import json, sys
try:
    commits = json.load(sys.stdin)
    if isinstance(commits, list) and commits:
        for c in commits:
            print(f'- \`{c[\"sha\"][:7]}\` {c[\"commit\"][\"author\"][\"date\"][:10]} {c[\"commit\"][\"message\"].splitlines()[0][:70]}')
    else:
        print('- (无 dev-1.1 数据)')
except Exception:
    print('- (无法获取 dev-1.1)')
"
echo ""
echo "### Releases 状态"
api "https://api.github.com/repos/a2aproject/A2A/releases?per_page=3" | python3 -c "
import json, sys
try:
    rels = json.load(sys.stdin)
    if isinstance(rels, list) and rels:
        for r in rels:
            print(f'- {r[\"tag_name\"]} ({r[\"published_at\"][:10]})')
    else:
        print('- (无 release)')
except Exception:
    print('- (无法获取)')
"
echo ""
echo "### 新 Issues（enhancement）"
api "https://api.github.com/repos/a2aproject/A2A/issues?state=open&labels=enhancement&per_page=5" | python3 -c "
import json, sys
try:
    issues = json.load(sys.stdin)
    if isinstance(issues, list) and issues:
        for i in issues:
            print(f'- #{i[\"number\"]} {i[\"title\"][:70]}')
    else:
        print('- (本周无 enhancement 类 open issues)')
except Exception:
    print('- (无法获取)')
"
echo ""

# ——— ANP ———
echo "## ANP (社区)"
echo "### 最新 Commits"
api "https://api.github.com/repos/agent-network-protocol/AgentNetworkProtocol/commits?per_page=5" | python3 -c "
import json, sys
try:
    d = json.load(sys.stdin)
    if isinstance(d, list) and d:
        for c in d:
            print(f'- \`{c[\"sha\"][:7]}\` {c[\"commit\"][\"author\"][\"date\"][:10]} {c[\"commit\"][\"message\"].splitlines()[0][:70]}')
    else:
        print('- 暂无更新')
except Exception:
    print('- (无法获取)')
"
echo ""

# ——— IBM ACP ———
echo "## IBM ACP (Bee)"
echo "### 归档状态复核"
api "https://api.github.com/repos/i-am-bee/acp" | python3 -c "
import json,sys
try:
    d=json.load(sys.stdin)
    print(f\"- archived: {d.get('archived')} | pushed_at: {str(d.get('pushed_at'))[:10]}\")
except Exception as e:
    print(f'- (采集失败: {e})')
"
} > "$REPORT_FILE"

echo "报告已生成: $REPORT_FILE"

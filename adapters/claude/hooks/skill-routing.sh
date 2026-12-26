#!/usr/bin/env bash
# UserPromptSubmit hook: surface the ai-skills routing table to the model.
#
# Why this exists: ai-skills are description-matched only, and transcripts show
# they fire ~1x per session — the review-shaped ones win, while search-first /
# debugging / verification-loop never trigger. superpowers gets invoked because
# a SessionStart hook injects its dispatcher every session. This does the same
# for ai-skills, but per-prompt and scoped.
#
# Emits two parts via hookSpecificOutput.additionalContext:
#   1. a core block (always) — intent-routed skills the model must weigh itself,
#      because Thai intent phrasing defeats keyword matching (measured 1/14 hits
#      vs 17/17 for English domain nouns; see adapters/claude/README.md)
#   2. domain skills whose keywords match THIS prompt (at most MAX_MATCHES)
#
# Never blocks. Any failure exits 0 silently — a routing nudge must never cost
# the operator a turn.
#
# Matching: the prompt is lowercased and every non-alphanumeric byte becomes a
# space, so the haystack is space-delimited and space-wrapped. Patterns use
# explicit leading/trailing spaces for word matches (" ui ") instead of \b,
# which is not portable across BSD and GNU grep.
# Note this also means "go.mod" is matched as "go mod" and ".env" as " env ".

set -uo pipefail

MAX_MATCHES=6

input="$(cat 2>/dev/null)" || exit 0
prompt="$(printf '%s' "$input" | jq -r '.prompt // empty' 2>/dev/null)" || exit 0
[ -z "$prompt" ] && exit 0

# Slash commands carry their own instructions; a second routing table is noise.
case "$prompt" in /*) exit 0 ;; esac

# Subagent completion notices are machine-written; measured 10% of hooked turns
# and ~1 skill call in 117. Their long bodies also trip keyword rows.
case "$prompt" in "<task-notification"*) exit 0 ;; esac

# Core block cadence: measured intent-skill call rate is 22% on a session's first
# prompt and 3-6% afterwards, so repeating it every turn is mostly noise. Send it
# on the first prompt of a session and every CORE_EVERY-th after (a compaction
# drops the earlier copy). No session_id or unwritable state dir -> every prompt.
CORE_EVERY=20
show_core=1
sid="$(printf '%s' "$input" | jq -r '.session_id // empty' 2>/dev/null | tr -cd 'A-Za-z0-9_-')"
if [ -n "$sid" ]; then
  state_dir="${SKILL_ROUTING_STATE_DIR:-${TMPDIR:-/tmp}/ai-skills-routing}"
  if mkdir -p "$state_dir" 2>/dev/null; then
    n="$(cat "$state_dir/$sid" 2>/dev/null)"; n="${n:-0}"
    case "$n" in *[!0-9]*) n=0 ;; esac
    [ $((n % CORE_EVERY)) -ne 0 ] && show_core=0
    printf '%s' $((n + 1)) > "$state_dir/$sid" 2>/dev/null || show_core=1
  fi
fi

# lowercase -> punctuation to space -> collapse runs -> wrap in spaces
hay=" $(printf '%s' "$prompt" \
  | LC_ALL=C tr '[:upper:]' '[:lower:]' \
  | LC_ALL=C tr -c '[:alnum:]\200-\377' ' ' \
  | LC_ALL=C tr -s ' ') "

# skill ~ one-line hint ~ extended regex matched against $hay
#
# This table holds DOMAIN skills only — ones anchored to stable technical nouns
# the operator always types in English (proto, argocd, clickhouse, ...).
# Intent-routed skills live in the always-on core block below instead: Thai
# intent phrasing has unbounded surface forms, so keyword rows for them never
# converge. Do not add core-block skills back here (except the six borderline
# ones noted below, which keep their rows as a bonus signal on top of core).
#
# Deliberately absent everywhere: knowledge-capture, knowledge-promote,
# knowledge-source-review, session-handoff, mcp-audit, permission-tuner,
# self-learning — operator-invoked / work-phase skills, not prompt-keyed.
# Every other new skill gets either a table row or a core-block line.
ROUTES=$(cat <<'TABLE'
api-contract-review~proto/gRPC/gateway mapping/field number~proto|grpc|gateway|openapi|swagger|endpoint|field number|contract
sql-review~SQL correctness/plan/index/transaction — PostgreSQL/pgx; ClickHouse ใช้ clickhouse-io~postgres| pgx | sql |explain|รีวิวคิวรี
library-docs-lookup~เช็ค API/เอกสารตามเวอร์ชัน; ใช้ provider ที่มีหรือ official docs เมื่อจำเป็น~context7|library documentation|library docs|sdk documentation|api documentation|pinned version|versioned docs|docs lookup|เอกสารไลบรารี|เอกสาร api
games-labs-api-review~Games Labs service + mobile-facing API~mission|wallet| vip |store|redemption|coupon|provider|backoffice|games labs|gameslabs
games-labs-implementation-status~คำถาม follow-up จาก mobile/QA/PM — เช็คโค้ดก่อนตอบ~ทีม mobile|mobile team|ตอบยังไง|ตอบอะไร|implemented yet|qa ถาม|ถามมา
change-impact-analysis~shared code/contract/schema/config ที่กระทบหลาย service~shared lib|impact|กระทบ|breaking|migration|schema
golang-service-review~handler/worker/consumer/repo ใน Go~handler|worker|consumer|repository|goroutine| golang | go service
golang-project-structure~วาง package/cmd/internal layout~โครงสร้าง|project structure|package layout| cmd | internal
rabbitmq-event-review~publisher/consumer/exchange/routing key/DLQ~rabbitmq|amqp|exchange|queue|routing key|publish|dead letter
clickhouse-io~ClickHouse table/ingestion/retention/analytics query~clickhouse
cloudwatch-log-evidence~CloudWatch Logs เป็นหลักฐาน: อ่านครบทุกหน้า, เทียบก่อน/หลัง deploy, join ด้วย request_id~cloudwatch|filter log events|log group|logs insights| ecs slip | ecs games
verifyslip-promote~ขึ้น slip-api/slip-system main→staging→prod ทีละ PR + dry-run tree + rollback~(slip api|slip system|verifyslip|upslip).*(promote|ขึ้น staging|ขึ้น prod|to staging|to prod|release pr)|(promote|ขึ้น staging|ขึ้น prod).*(slip api|slip system|verifyslip|upslip)
k8s-deploy-review~k8s/k3s manifest, ArgoCD, probes, image ref~kubernetes| k8s | k3s |kustomize|argocd|manifest|helm
cicd-pipeline-review~GitHub Actions, Dockerfile, build-push job~github actions|workflow|dockerfile|build push|pipeline| ci cd
secrets-management~secret/credential/token/.env/kubeconfig~secret|credential|access token|bearer token|api token|refresh token|auth token|jwt| env |kubeconfig|api key|รหัสผ่าน
dependency-guard~go.mod, Dockerfile, CI, shared dependency~go mod|go get|dependency|dependencies|bump|upgrade|package json
ui-ux-design~ออกแบบ UI ใหม่หรือปรับ UX เมื่อยังเลือกแนวทางได้~ (design|redesign|build|create|polish|improve|refine) (.* )?(website|dashboard|screen|form|page|component|ui|ux)s? | (ui|ux) (design|polish|redesign) |color palette|typography|(ออกแบบ|สร้าง|ทำ) ?(หน้าเว็บ|เว็บไซต์|landing page)|ออกแบบ(หน้า|เว็บ|ฟอร์ม)|(ออกแบบ|ปรับ|ปรับปรุง) ?(ui|ux|ดีไซน์)
frontend-ui-review~เทียบแบบและตรวจการแสดงผล ข้อความล้น และการโต้ตอบ~figma|tailwind|component| ui |หน้าจอ|responsive|frontend|css|visual regression|(modal|dialog) focus|(มือถือ|ปุ่ม|ฟอร์ม).*(ข้อความ|สระ|วรรณยุกต์).*(ล้น|ตัด|ซ้อน)
vendor-integration~provider callback, payout, launch URL, signature~vendor|callback|seamless|payout|balance| hmac |signature|third party
microservice-boundary-review~ownership / service ไหนควรถือ logic นี้~boundary|ownership|service ไหน|ควรอยู่ service|แยก service
tech-lead-review~architecture, cross-team impact, long-term maintainability~architecture|สถาปัตย|scalab|maintainab|long term|ระยะยาว
decision-grilling~stress-test แผน/design ก่อนลงมือ~ควรใช้|ตัดสินใจ|trade off|เลือกแบบไหน|approach ไหน|ดีกว่ากัน
decision-wayfinding~ปัญหาใหญ่/ยังไม่ชัด หลาย session → decision map ก่อน spec~wayfind|decision map|not yet known|still unclear|unknowns|ยังไม่ชัด|ยังไม่รู้จะ|หลาย session|multi session|หลายเรื่องต้องตัดสินใจ
deslop~กวาด AI slop ออกจาก diff ก่อน commit/handoff~slop|cleanup|ก่อน commit|tidy|เก็บกวาด
post-merge-cleanup~เก็บกวาดหลัง merge: worktree, branch local/remote, checkout หลัก — audit + recovery SHA ก่อนลบ~หลัง merge|after merge|post merge|ลบ worktree|worktree remove|เก็บกวาด worktree|merged branch|branch ที่ merge|ลบ branch|delete branch|prune branch|สลับ checkout|checkout หลัก
remove-ai-marks~ลบ AI provenance (invisible unicode / C2PA / EXIF) จากไฟล์ที่เราเป็นเจ้าของ~watermark|ลายน้ำ|c2pa|content credentials|exif| xmp |invisible unicode|zero width|synthid|ai provenance
humanizer~เกลาสำนวนที่ดูเป็น AI (EN/TH) โดยไม่เปลี่ยนข้อเท็จจริง/ตัวเลข/path~humaniz| de ai |ai sounding|sounds like ai|ai writing|เกลา|สำนวน|เหมือน ?ai ?เขียน|ดูเป็น ?ai|ลดความเป็น ?ai|เป็นธรรมชาติ
sprint-planning~แปลง goal/backlog เป็น scope + acceptance criteria~sprint|backlog|roadmap|วางแผน|แผนงาน
knowledge-query~งานนี้อาจพึ่งความรู้/ADR/บทเรียนเดิม~เคยทำ|ที่ผ่านมา|prior decision| adr
skill-authoring-review~แก้/เพิ่ม/ตัด skill ใน ai-skills~ai skills|skill md|skill authoring|สกิล
weekly-report~สรุปงานรายสัปดาห์ส่งทีม และ/หรือ Weekly Review ตามที่ขอ~weekly update|weekly review|สรุปงาน|สัปดาห์นี้|อาทิตย์นี้
socraticode-discovery~SocratiCode search/symbol/graph + ความสดของ index~socraticode|codebase search|semantic search|index
datadog-observability~metric/log/trace/dashboard/monitor/SLO~datadog|metric|dashboard|monitor| slo |observab
TABLE
)

matches=""
count=0
while IFS='~' read -r skill hint regex; do
  [ -z "${skill:-}" ] && continue
  [ "$count" -ge "$MAX_MATCHES" ] && break
  if printf '%s' "$hay" | grep -Eqi -- "$regex" 2>/dev/null; then
    matches="${matches}  ${skill} — ${hint}"$'\n'
    count=$((count + 1))
  fi
done <<< "$ROUTES"

# Intent-routed skills: always shown, the model judges applicability itself.
# Thai intent phrasing defeats grep (measured), so these never rely on keywords.
ctx=""
if [ "$show_core" -eq 1 ]; then
ctx="[ai-skills routing] — ประเมินเองว่า prompt นี้เข้าข้อไหน แล้วเรียก skill นั้นก่อนเริ่ม:
  search-first ก่อนไล่หาไฟล์ · debugging ก่อนเสนอ fix · verification-loop ก่อนเคลมว่าเสร็จหรือสรุปสาเหตุ
  code-review เมื่อถูกขอให้ดู diff/PR · completion-audit เมื่อรับงานที่คนอื่นบอกว่าเสร็จ
  release-checklist ก่อน deploy · incident-response ถ้าของจริงล่ม · model-router ถ้างานเบากว่าโมเดล
  minimal-change-review ถ้าจะเพิ่มไฟล์/scaffold/abstraction · deslop ก่อน commit/handoff
  golang-project-structure วาง package/layout · decision-grilling ก่อนเลือก approach
  knowledge-query ถ้าอาจมีบทเรียน/ADR เดิม · microservice-boundary-review ใครควร own logic/data
  games-labs-implementation-status ตอบคำถาม follow-up จาก mobile/QA/PM
  library-docs-lookup ถ้า API/เอกสารของไลบรารีหรือแพลตฟอร์มยังไม่ชัดว่าตรงเวอร์ชัน

[ai-skills rules] — กติกา ไม่ใช่ skill ใช้ทันทีเมื่อเข้าเงื่อนไข แม้กำลังใช้ skill อยู่:
  ก่อนแก้โค้ด/ไฟล์/dependency → ai-skills/rules/minimal-change/RULE.md
  ก่อนเพิ่มโค้ด/dependency/abstraction → ai-skills/rules/reuse-before-build/RULE.md
  ก่อนสร้างไฟล์/helper/config/fixture ใหม่ → ai-skills/rules/search-before-create/RULE.md
  ก่อนอ้างพฤติกรรม/ความเสี่ยง/root cause ของ repo → ai-skills/rules/evidence-required/RULE.md
  ก่อนเคลมว่าเสร็จ/fix/merge/deploy/handoff → ai-skills/rules/verify-before-final/RULE.md
  ระหว่างรวบรวม context → ai-skills/rules/context-discipline/RULE.md
  (no-secrets-in-repo, test-integrity, schema-change-needs-migration อยู่ใน CLAUDE.md แล้ว)"
fi

if [ -n "$matches" ]; then
  [ -z "$ctx" ] && ctx="[ai-skills routing]"
  ctx="${ctx}

domain skill ที่ keyword ตรงกับ prompt นี้:
${matches}
อ่านก่อนเริ่ม ถ้าเข้าเงื่อนไข ห้ามข้ามเพราะ \"งานเล็ก\" — keyword match เป็นแค่ตัวชี้ ไม่ใช่คำสั่ง"
fi

[ -z "$ctx" ] && exit 0

jq -n --arg c "$ctx" \
  '{hookSpecificOutput: {hookEventName: "UserPromptSubmit", additionalContext: $c}}' \
  2>/dev/null || exit 0

exit 0

# AI Skills

Reusable AI working skills for Codex, Grok Build, Claude, and other coding agents.

This repository is the reusable thinking layer for AI-assisted development. It should stay separate from project-specific orchestration tools such as `ai-dev-office/`.

- `ai-dev-office/` answers: who should do the work, in what order, with what handoff contract.
- `ai-skills` answers: how the agent should think while debugging, reviewing, integrating, or releasing.
- `knowledge-base/` answers: what durable project knowledge, decisions, flow maps, and reviewed notes exist.

## Why this is separate

`ai-skills` is designed to travel across projects.

Project repositories change. Teams, services, APIs, and deployment targets change. But many working principles should stay reusable: how to debug from evidence, review production risk, protect API contracts, verify dependencies, prepare releases, and use discovery tools without treating them as source-of-truth.

Keeping those principles in a separate repository makes them portable across future work. A project can consume `ai-skills/` through `AGENTS.md`, Grok Build rules, Claude skills, or other agent adapters without copying the same guidance into every codebase.

This keeps project repos focused on project-specific rules, while `ai-skills` keeps the reusable operating system for AI-assisted engineering.

## Evidence-first role

`ai-skills` is the policy, reusable playbook, review-check, and agent behavior
contract layer. It is not an orchestrator and not a source of truth. Skills guide
how agents reason, review, debug, plan, and produce outputs for work such as
`api-contract-review`, `tech-lead-review`, `dependency-guard`, `debugging`,
`sprint-planning`, `rabbitmq-event-review`, and `golang-service-review`.

Each skill should define:

- use when
- do not use when
- goal
- required inputs
- process
- output format
- anti-patterns

Current repository files, tests, CI, logs, runtime config, current contracts, and
actual runtime behavior still decide what is true.

## Relationship to knowledge-base

`knowledge-base/` is the durable project memory: decisions, flow maps, project notes, templates, and reviewed engineering knowledge.

`ai-skills/` is the reusable agent behavior layer: rules and skills for how agents should search, verify, review, debug, and change systems.

Use `knowledge-base/` for project context and long-lived notes, but do not treat it as stronger evidence than current repository files, tests, CI, logs, or production signals.

## Knowledge Operations

These skills connect the reusable behavior layer to the durable memory layer.

| Skill | Use when |
| --- | --- |
| `knowledge-query` | A task may depend on durable project memory, prior decisions, architecture notes, lessons, flow maps, or knowledge-base context |
| `knowledge-capture` | Completed work reveals durable decisions, lessons, project understanding, flows, or reusable knowledge that should be captured |
| `knowledge-promote` | Inbox or project notes may need promotion into ADRs, reusable lessons, concepts, flow maps, or skills |
| `knowledge-source-review` | Reviewing notes for sources, freshness, publication safety, broken links, or drift from current repository evidence |
| `weekly-report` | The recurring weekly work summary is due — build it from git history and run state as the paste-ready team update, the sourced Weekly Review log entry, or both, whichever was asked for |
| `self-learning` | Propose-only loop: gather feedback, triage to one of five outcomes, delegate, and propose a change for approval |

## Tech Lead OS Bridge / Productivity Layer

These skills improve session quality and skill-library hygiene without declaring
the full v4 Tech Lead OS complete.

| Skill | Use when |
| --- | --- |
| `skill-authoring-review` | Creating, editing, reviewing, or pruning ai-skills guidance, frontmatter, routing, or behavior contracts |
| `decision-grilling` | Stress-testing a plan, design, architecture choice, rollout, or implementation approach before work begins |
| `decision-wayfinding` | Shaping a large, foggy, multi-session problem into a persistent decision map (destination, dependencies, frontier, fog, checkpoints) that ends in an implementation-ready spec, never implementation |
| `session-handoff` | Compacting current work into a handoff for another agent, session, reviewer, or future continuation — including snapshotting critical working state before context compaction and restoring it after |
| `defect-class-sweep` | Hunting every instance of a defect class across services, scoped by capability rather than file proximity |
| `deslop` | Sweeping a finished diff or branch for AI-generated slop before commit, review, or handoff |
| `post-merge-cleanup` | Tidying up after a merge or promote in one audited pass — worktrees, local and remote branches, the main checkout, and closed leftovers — deleting only the rows the user confirms, each with a recovery SHA |
| `permission-tuner` | Turning repeated permission prompts into proposed risk-tiered allow/deny rules |
| `mcp-audit` | Auditing connected MCP servers for tool-count overhead, redundancy, and actual usage |
| `model-router` | Advising model/effort for Claude Code, Codex, and Grok Build with shared complexity/risk rules, runner-specific mappings, and reviewer model checks |
| `completion-audit` | Auditing work another agent, handoff, PR, or past session claims is complete — re-run claimed checks against the real diff before accepting |
| `multica-office-workflow` | Recording, starting, following up, or accepting Multica engineering work with repository scope, AI Office evidence links, and delivery gates |
| `remove-ai-marks` | Stripping AI provenance from content we own — invisible Unicode in text, C2PA/EXIF/XMP and generator metadata on images, PDF, DOCX, SVG, HTML, Markdown — via the local watermarks-remover service |
| `humanizer` | Making English or Thai prose read like the writer wrote it, on request, without changing facts, numbers, paths, or technical terms; wraps the pinned upstream blader/humanizer catalog (MIT) with a Thai overlay |

`multica-office-workflow` starts as an operator-approved beta pilot. Its
[behavioral replay and initial rollout report](docs/reports/2026-11-04-multica-office-workflow.md)
separates supplied-input evaluation, workspace binding and runtime execution.

## SQL and Library Documentation Review

| Skill | Use when |
| --- | --- |
| `sql-review` | Reviewing query correctness, plans, indexes, transactions, or migrations; first supported scope is PostgreSQL and Go/pgx |
| `library-docs-lookup` | An API or version uncertainty needs attributable documentation from an existing provider or official versioned docs |

Both start at beta with behavioral cases. Documentation lookup is optional and
reports requested versus served versions; Context7 success can serve a different
version. SQL review reuses the migration rule and does not require Context7.
Installer/validator success is separate from behavioral replay and fresh-session
discovery on each lane. See the [implementation plan](docs/plans/2026-10-28-sql-review-library-docs-lookup.md).
The [verification report](docs/reports/2026-10-28-sql-review-library-docs-lookup.md)
records passing case replays on all three lanes and the remaining rollout limits.
Codex plugin consumers need to refresh their cached installation to load the
updated package; editing this source repository does not update an existing cache.

## Operations Evidence and VerifySlip Promotion

| Skill | Use when |
| --- | --- |
| `cloudwatch-log-evidence` | CloudWatch Logs must become evidence: post-deploy checks, before/after comparisons, request_id joins across services, error or 5xx counts in a fixed window |
| `verifyslip-promote` | Promoting VerifySlip `slip-api` / `slip-system` from `main` to `staging` to `prod`, each step through a PR, with a dry-run tree check, rollback revision and post-deploy evidence |

Both are beta. The 2026-11-01 replay on Claude, Codex and Cursor had no fails
and recorded `partial` with the remaining gaps in `known_failure_modes`; see the
[replay report](docs/reports/2026-11-01-ops-evidence-skills-replay.md). They come from a 2026-10-30/31 session that
repeated these reads and one promotion by hand.

## Recommended project layout

```text
project-root/
  AGENTS.md
  .cursor/rules/
  ai-dev-office/      # optional orchestration framework
  knowledge-base/     # optional durable project memory
  ai-skills/          # reusable skill/checklist library
```

## Version

See [VERSION.md](VERSION.md) for the current skill taxonomy, quality/adoption status, and future version themes.

## Core Skill Layers

These are the skills counted toward the v2.0 target in [VERSION.md](VERSION.md).

## Guardrail Rules

These apply before choosing a larger implementation path.

| Skill or rule | Use when |
| --- | --- |
| `minimal-change-review` | Before modifying code, creating files, adding dependencies, scaffolding features, or checking for overbuilt implementations |
| `verification-loop` | Before final answers, fix claims, merge/deploy readiness, release notes, handoff claims, or a diagnosis/tool-state claim someone will act on |
| `search-first` | Starting implementation, debugging, refactoring, review, or repository discovery in an unfamiliar area; when repository context is large, stale, tool-derived, or likely to overload the session; or orienting fast with a one-screen module map of entry points, modules, flow, and coupling |
| `change-impact-analysis` | Changing shared code, contracts, schemas, generated code, service behavior, runtime config, or high-risk production paths |
| `rules/reuse-before-build/RULE.md` | Checking need, existing code, standard library, platform/native features, existing dependencies, then smallest new code |
| `rules/minimal-change/RULE.md` | Keeping edits scoped to the smallest safe change |
| `rules/search-before-create/RULE.md` | Searching before creating files, helpers, DTOs, configs, hooks, scripts, workflows, fixtures, or templates |
| `rules/evidence-required/RULE.md` | Requiring source, command, test, CI, log, or runtime evidence for codebase claims |
| `rules/verify-before-final/RULE.md` | Requiring relevant verification before completion, fix, merge, deploy, or handoff claims |
| `rules/context-discipline/RULE.md` | Gathering targeted context without dumping broad repository state |
| `rules/no-secrets-in-repo/RULE.md` | Writing or committing any file that could carry a credential value, including `.env` and `.env.*`, fixtures, manifests, and docs |
| `rules/test-integrity/RULE.md` | Fixing a bug, or making a failing test, lint, or CI check pass — requires a regression test and forbids weakening checks to reach green |
| `rules/schema-change-needs-migration/RULE.md` | Changing a model, entity, DDL file, index, constraint, or stored enum — requires a migration in the same change, plus deploy order and rollback |

### Foundation

| Skill | Use when |
| --- | --- |
| `debugging` | Investigating bugs, broken behavior, failed tests, logs, stack traces |
| `code-review` | Reviewing code changes before merge or handoff |
| `dependency-guard` | Changing Go modules, Dockerfiles, CI build rules, or shared-lib versions |
| `release-checklist` | Preparing deployment, production rollout, verification, or rollback notes |

### Architecture

| Skill | Use when |
| --- | --- |
| `tech-lead-review` | Evaluating architecture, ownership, cross-team impact, risk, scalability, or maintainability |
| `microservice-boundary-review` | Changing service ownership, service boundaries, gRPC contracts, or event flows |
| `rabbitmq-event-review` | Changing RabbitMQ publishers, consumers, event schemas, routing keys, retries, DLQs, or async service flows |

### Platform

| Skill | Use when |
| --- | --- |
| `socraticode-discovery` | Starting repository-specific discovery with SocratiCode, search, symbol lookup, or graph analysis |
| `golang-service-review` | Reviewing Go service implementation, context propagation, errors, repositories, tests, module hygiene, or production readiness |
| `datadog-observability` | Reviewing metrics, logs, traces, dashboards, monitors, SLOs, tags, or incident visibility |

### Specialized

| Skill | Use when |
| --- | --- |
| `golang-project-structure` | Creating or reorganizing a Go project, choosing package/module boundaries, executable layout, dependency direction, or locations for application and operational code |
| `ui-ux-design` | Designing a new interface, redesigning a flow or refining open UI decisions. Works standalone and selectively consults UI UX Pro Max, Impeccable and Hallmark when available |
| `frontend-ui-review` | Implementing or reviewing frontend pages and components against Figma, project design systems, responsive requirements, interaction states, or accessibility expectations |
| `clickhouse-io` | Designing, reviewing, or debugging ClickHouse tables, ingestion, analytics queries, retention, or event storage |

### Delivery / Infra

The thinking layer for the `devops` agent: GitHub Actions + ECR/ECS (current Games Labs lane — see `playbooks/games-labs/ecs-deploy.md`), plus GHCR + k3s + Kustomize + ArgoCD (legacy lane, kept for reuse).

| Skill | Use when |
| --- | --- |
| `cicd-pipeline-review` | Changing GitHub Actions / CI/CD workflows, build-push-deploy jobs, action versions, workflow permissions, pipeline secrets, Dockerfiles, multi-stage builds, base images, build secrets, or image reproducibility/hygiene |
| `k8s-deploy-review` | Changing Kubernetes/k3s manifests, Kustomize overlays, probes, resource limits, rollout strategy, image references, ArgoCD Applications, sync policies, declared image versions, or reconciling git-as-source-of-truth against live cluster state |
| `incident-response` | Triage, containment, rollback decision, runbook, and post-incident review during a production incident or degradation |
| `secrets-management` | Provisioning, rotating, scoping secrets/tokens/kubeconfig and keeping plaintext out of git, logs, and image layers |

### Earth

| Skill | Use when |
| --- | --- |
| `games-labs-api-review` | Reviewing Games Labs API, gateway, mobile, missions, wallet, VIP, store, or provider-facing changes |
| `games-labs-implementation-status` | Answering Games Labs follow-up status questions such as implemented yet, fix before reply, deploy confirmed, or what reply to send |
| `sprint-planning` | Turning goals, backlog items, incidents, or stakeholder requests into bounded sprint scope and verification plans |

## Compatibility Skills

These remain available for v1 compatibility and broader routing, but they are not counted in the v2.0 core completion total.

| Skill | Use when |
| --- | --- |
| `api-contract-review` | Changing APIs, protobuf contracts, gRPC services, grpc-gateway routes/mappings, generated artifacts, wire compatibility, or frontend/mobile integrations outside a more specific domain skill |
| `vendor-integration` | Integrating third-party APIs, callbacks, provider platforms, payment/game vendors, or seamless game provider integrations (balance callbacks, payout flows, launch URLs, signatures, round APIs) outside a more specific domain skill |

## Adapter strategy

Adapters should be thin. Do not duplicate full skill text in tool-specific files.

- Codex: reference this repository from project `AGENTS.md`.
- Grok Build: use `.mdc` rules that route to the matching `skills/<skill>/SKILL.md`.
- Claude Code: expose each folder under `skills/` as a Claude-compatible skill.
- Multica: import an approved canonical skill source into its workspace as a
  runtime snapshot; use the [Multica adapter](adapters/multica/README.md) for
  the duplicate check and refresh contract.
- Cross-lane named agents such as `knowledge-librarian` keep one behavioral
  contract in `ai-dev-office/` and thin launch adapters under
  `adapters/{claude,codex,cursor}/agents/`.

### Named-agent setup

Named-agent wiring is declared once in `adapters/agents-manifest.yaml`. Install
all supported lane adapters into the parent workspace, or install/check one lane:

The manifest validator also checks each adapter's declared identity: `name` in
Claude and Grok Build YAML frontmatter, and the top-level `name` in Codex TOML.

The manifest tools require Ruby 2.4+ with its standard `yaml` library.

```bash
scripts/install-agents.sh --all
scripts/install-agents.sh --lane claude
scripts/install-agents.sh --lane codex --check
scripts/install-agents.sh --lane cursor --target /path/to/workspace
```

The installer uses absolute symlinks, prunes only stale links owned by this
repository, preserves unrelated workspace agents, and supports a non-writing
`--check` mode. Installation proves adapter wiring; it does not claim that a
lane can launch successfully when credentials or runtime support are unavailable.

### Grok Build setup

Grok Build was formerly Cursor. The installer and the `--lane cursor` ID
retain their original names. Check `grok inspect --json` in the target
directory for the CLI's actual rules, skills, agents and MCP registrations.
An installed IDE adapter does not guarantee CLI discovery. If a role is
missing, point `grok --agent` at its Markdown definition or link it under
`.grok/agents/`. Do not install skill routing in a deliberately isolated session.

The Grok Build IDE loads `.mdc` rules from `<workspace-root>/.cursor/rules/` — it
does **not** read `adapters/cursor/rules/` on its own. Use the installer so the
rules land in the right place with the correct skill-path prefix for the folder
you open as the Grok Build workspace. Do not hand-copy the `.mdc` files.

```bash
# Default — you open the PARENT folder that contains ai-skills/ as the Grok Build
# workspace (the recommended layout). Symlinks rules into <parent>/.cursor/rules,
# keeping the committed `ai-skills/skills/...` prefix that resolves from there:
scripts/install-cursor.sh
# or target an explicit parent:
scripts/install-cursor.sh --nested /path/to/project-root

# You open ai-skills ITSELF as the Grok Build workspace: rewrites the prefix to
# `skills/...` and copies into ai-skills/.cursor/rules:
scripts/install-cursor.sh --standalone
```

Which folder is your workspace? In Grok Build, the top item in the file explorer is
the workspace root. If it's the parent containing `ai-skills/`, use the default;
if it's `ai-skills` itself, use `--standalone`.

Rules use `globs` + `alwaysApply: false`, so they attach when you edit a
matching file (e.g. `*.proto`, `go.mod`), not on every prompt. After install,
edit a matching file and confirm the rule appears in Grok Build's active context.

An operator who runs several agents and keeps Grok Build as an intentionally
un-wired oracle lane (see knowledge-base ADR-0002) should simply not run this.

### Claude Code setup

Claude Code discovers skills from `<workspace-root>/.claude/skills/` (and the
per-user `~/.claude/skills/`), but never reads this repo's `skills/` on its own.
Use the installer to mirror every skill folder there as an absolute symlink, so
repo edits and `git pull` flow through without re-copying. Do not hand-symlink
folder by folder — that is how the mirror drifts when skills are added or removed.

```bash
# Default — you open the PARENT folder that contains ai-skills/ as the Claude
# Code workspace (the recommended layout). Symlinks into <parent>/.claude/skills:
scripts/install-claude.sh
# or target an explicit parent / the user library:
scripts/install-claude.sh --nested /path/to/project-root
scripts/install-claude.sh --standalone   # into ai-skills/.claude/skills
scripts/install-claude.sh --user         # into ~/.claude/skills
```

The installer also prunes stale mirror entries (symlinks pointing at deleted or
renamed skills), leaves unrelated libraries untouched, and runs the validator.
New or removed skills take effect in the next Claude Code session.

### Claude hooks (enforcement lane)

Skills and rules are guidance an agent may ignore. Claude Code hooks can
actually stop a tool call, so the hook scripts ship under
`adapters/claude/hooks/` and install the same way:

```bash
scripts/install-claude-hooks.sh
scripts/install-claude-hooks.sh --nested /path/to/project-root
scripts/install-claude-hooks.sh --standalone
scripts/install-claude-hooks.sh --user
```

To measure whether routing changes actually move skill use, count calls from the
agents' own transcripts (read-only, stdlib Python; compare a `--until` window with
a `--since` window around the change):

```bash
scripts/skill-usage-report.py --since 2026-09-30 --no-replay
scripts/skill-usage-report.py --agent codex --codex-usage --since 2026-09-16 --until 2026-09-29
```

It reports Claude (intent-skill call rate overall and by turn position, task-
notification noise, keyword-row hit rate), Codex (sessions with an ai-skills
`SKILL.md` read, per month), and Grok Build (assistant-side skill paths; low
confidence). Counts are not a quality judgment; the docstring lists the known
measurement traps.
The opt-in Codex usage summary reads recorded `token_count` events and reports
telemetry coverage, first-call and whole-session input/cache/output medians, and
aggregate cached-input share. It does not attribute tokens to a prompt segment,
measure elapsed time or price, or score task quality. Compare equal-length UTC
windows with similar task mixes before and after a routing change.

It symlinks the hooks, prunes stale links, runs their case-table tests, and
reports any hook not yet referenced by `settings.json` — it never edits
`settings.json` itself. Currently ships `guard-env-write.sh` and
`guard-env-bash.sh`, which enforce `rules/no-secrets-in-repo/RULE.md` at the
tool layer for the Claude lane only, plus `skill-routing.sh`, an advisory
UserPromptSubmit hook that surfaces a core block of intent-routed (first prompt per session, then periodically)
skills plus keyword-matched domain skills, so routing does not depend on
description matching alone, plus `clean-invisible-unicode.sh`, a mutating
PostToolUse hook that strips invisible Unicode from every text file an agent
writes by delegating to the `remove-ai-marks` cleaner. See `adapters/claude/README.md` for scope
limits before relying on them.

## Quality checks

Run the local validator before release or adapter sync:

```bash
scripts/validate-skills.sh
```

The validator checks skill frontmatter, required contract sections, folder/name
alignment, skill coverage across README / VERSION / root `AGENTS.md` / Codex /
Grok Build adapters, Games Labs playbook coverage across every routing surface, and
that the paths a `SKILL.md` points at resolve to real files.

Smoke-test the installers with:

```bash
scripts/test-install-cursor.sh   # Grok Build: nested + standalone layouts
scripts/test-install-claude.sh   # Claude: sync + prune + idempotent
scripts/test-install-agents.sh   # Named agents: manifest + prune + check + repair
```

All installer smoke tests run in CI on pushes to `main` and on pull requests via
`.github/workflows/validate.yml`.

## Adoption workflow

1. Add the smallest relevant adapter snippet or rule to the consuming project.
2. Keep project-specific truth in that project's `AGENTS.md`, code, tests, CI, logs, and production evidence.
3. Keep `ai-skills` as reusable guidance; do not copy full skill bodies into adapters.
4. Run `scripts/validate-skills.sh` after changing skill routing or version tables.

## Examples

Use these as starter `AGENTS.md` files when consuming `ai-skills/` from another repository.

- `examples/generic-go-service/AGENTS.md` for a normal Go service repo.
- `examples/games-labs/AGENTS.md` for the Games Labs workspace with `ai-dev-office/`, SocratiCode, gateway/protobuf, RabbitMQ, providers, and shared-lib concerns.

## Playbooks

Playbooks hold domain-specific operating rules that are too specific for generic skills.

- `skills/api-contract-review` describes how to review API contracts in general.
- `playbooks/games-labs/api-review.md` describes Games Labs-specific API expectations such as status values, client UX routing, idempotency, gateway/protobuf alignment, and rollout checks.
- `playbooks/games-labs/mobile-contract-handoff.md` describes how to answer mobile/web contract questions from current API, gateway, protobuf, client, docs, and runtime evidence.
- `playbooks/games-labs/shared-lib-rollout.md` describes how to check shared-lib adoption, pseudo-version alignment, generated contract drift, and cross-repo build evidence.
- `playbooks/games-labs/provider-settlement.md` describes how to review provider settlement across callback acceptance, wallet correctness, round lifecycle, events, and reconciliation.
- `playbooks/games-labs/missions-events.md` describes how to debug mission progress through producer events, RabbitMQ routing, consumers, mission rules, and client-facing status.
- `playbooks/games-labs/ecs-deploy.md` describes the AWS ECS deploy lane: staging/prod workflows, the `ecs/env.names` env contract, Cloud Map service URLs, fail-loud deploy checks, and rollback by task-definition revision.

## v3 Games Labs Playbooks

The v3 expansion adds production/domain playbooks before broad new skills. These playbooks capture high-reuse Games Labs operating patterns while keeping the generic skill catalog small.

Each playbook is described under [Playbooks](#playbooks) above; completion status is tracked in [VERSION.md](VERSION.md) (V3 Completion). This section intentionally keeps no second list, so description and status never drift apart.

## Source of truth rule

The actual repository files, tests, build output, CI, and production logs always beat AI memory, indexed context, old summaries, or previous task history.

Apparently this needs to be written down because machines learned confidence from humans.

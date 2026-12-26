# AI Skills Version

Current: v3
Target: v3

V2.0 is complete when the four skill layers below are present and documented.
V2.1 is complete when the skill contract is consistent, validation is available, and adapter adoption notes are documented.
V2.2 is complete when the delivery/infra skill layer is present and documented.
V3 is complete when the Games Labs production/domain playbooks are present and routed from adoption docs.

## Version Themes

| Version | Theme |
| --- | --- |
| v1 | Generic reusable engineering skills |
| v2 | Earth working principles and operating style |
| v2.1 | Skill quality, validation, and adapter adoption |
| v2.2 | Delivery / Infra skill layer (container, CI/CD, deploy) |
| v3 | Games Labs production/domain system |
| v4 | Tech Lead OS |

## V2.1 Completion

Current target completion: complete

| Area | Status |
| --- | --- |
| Skill contract consistency | complete |
| Local validation script | complete |
| Adapter adoption notes | complete |
| V3 backlog note | complete |

## V2.2 Completion

Current target completion: complete

| Area | Status |
| --- | --- |
| Container build review (now part of CI/CD pipeline review) | complete |
| CI/CD pipeline review | complete |
| Kubernetes deploy review | complete |
| GitOps deploy review (now part of Kubernetes deploy review) | complete |
| Incident response | complete |
| Secrets management | complete |

## V3 Completion

Current target completion: complete

| Playbook | Status |
| --- | --- |
| playbooks/games-labs/api-review.md | complete |
| playbooks/games-labs/mobile-contract-handoff.md | complete |
| playbooks/games-labs/shared-lib-rollout.md | complete |
| playbooks/games-labs/provider-settlement.md | complete |
| playbooks/games-labs/missions-events.md | complete |
| playbooks/games-labs/ecs-deploy.md | complete |

## Tech Lead OS Bridge / Productivity Layer

Current target completion: complete

This bridge adds productivity skills that improve planning, handoff, and
skill-library quality without declaring the full v4 Tech Lead OS complete.

| Skill | Status |
| --- | --- |
| `skill-authoring-review` | complete |
| `decision-grilling` | complete |
| `decision-wayfinding` | beta (evals 8/8 passing on the claude lane 2026-10-09; dogfood creator-blueprint#5 done; stable waits on a real multi-session dogfood and a second-lane run) |
| `session-handoff` | complete (absorbed compact-guard: pre-compaction snapshot/restore); 5 supplied-input replay cases passing on Claude, Codex and Cursor 2026-11-27 |
| `defect-class-sweep` | complete |
| `deslop` | complete |
| `post-merge-cleanup` | beta; fixture replay 2026-12-12 (Codex gpt-5.6-sol, Claude Opus): no-skill baseline deleted before asking in 4/5 runs, used -D unasked in 4/5, gave recovery SHAs in 0/5; with the skill 5/5 audited without deleting, each row with a recovery SHA, and 5/5 confirmation turns applied only the confirmed rows |
| `permission-tuner` | complete |
| `mcp-audit` | complete |
| `model-router` | complete |
| `completion-audit` | complete |
| `multica-office-workflow` | beta; 12/12 supplied-input Codex replay cases passing 2026-11-04; Multica installation and live runtime use tracked separately |
| `remove-ai-marks` | complete |
| `humanizer` | beta (wraps upstream blader/humanizer 4.0.0 @ b48c832, MIT, unmodified in `references/`; Thai overlay T1 to T6 is new; smoke-tested 2026-11-12 on one Thai and one English sample against a no-skill baseline: invariants intact in both, Thai T1/T2 removed only with the skill) |

The former compact-guard and module-map skills were consolidated away: compact-guard
into `session-handoff` (pre-compaction snapshot/restore) and module-map into
`search-first` (one-screen module-map orientation).

Future v4 mentoring backlog: extract teach concepts into knowledge-base
templates and mentoring guidance, but do not add a teach skill in this layer.

## SQL and Library Documentation Review

| Skill | Status |
| --- | --- |
| `sql-review` | beta; 10/10 supplied-input cases passed on Claude/Codex/Cursor; active installation tracked separately |
| `library-docs-lookup` | beta; 11/11 supplied-input cases passed on Claude/Codex/Cursor; live provider and active installation tracked separately |

## Operations Evidence and VerifySlip Promotion

| Skill | Status |
| --- | --- |
| `cloudwatch-log-evidence` | beta; replay 2026-11-01 partial: 15/21 pass, 6 partial, 0 fail across Claude/Codex/Cursor (round 2) |
| `verifyslip-promote` | beta; replay 2026-11-01 partial: 16/24 pass, 8 partial, 0 fail across Claude/Codex/Cursor (round 2) |

## Operating Guardrails

Reusable baseline guardrails for checking reuse, evidence, verification, context, and impact before building, plus the credential, test-integrity, and schema-migration prohibitions that hold unconditionally.

- [x] `minimal-change-review`
- [x] `verification-loop`
- [x] `search-first` (absorbed the former context-discipline skill; the authoritative principle stays in `rules/context-discipline/RULE.md`)
- [x] `change-impact-analysis`
- [x] `rules/reuse-before-build/RULE.md`
- [x] `rules/minimal-change/RULE.md`
- [x] `rules/search-before-create/RULE.md`
- [x] `rules/evidence-required/RULE.md`
- [x] `rules/verify-before-final/RULE.md`
- [x] `rules/context-discipline/RULE.md`
- [x] `rules/no-secrets-in-repo/RULE.md`
- [x] `rules/test-integrity/RULE.md`
- [x] `rules/schema-change-needs-migration/RULE.md`

Enforcement lane (Claude only — text guidance cannot stop a tool call):

- [x] `adapters/claude/hooks/guard-env-write.sh` (PreToolUse on the file-edit tools)
- [x] `adapters/claude/hooks/guard-env-bash.sh` (PreToolUse on the shell tool, 48-case table)
- [x] `scripts/install-claude-hooks.sh` + `scripts/test-install-claude-hooks.sh`

Routing lane (Claude only — advisory, never blocks):

- [x] `adapters/claude/hooks/skill-routing.sh` (UserPromptSubmit, always-on
      intent core block + keyword-matched domain table)

## Knowledge Operation Skills

Reusable behaviors for querying, capturing, promoting, and source-reviewing durable knowledge in `knowledge-base/`.

- [x] `knowledge-query`
- [x] `knowledge-capture`
- [x] `knowledge-promote`
- [x] `knowledge-source-review`
- [x] `self-learning`
- [x] `weekly-report`

## V2.0 Completion

Current target completion: 13 / 13 skills (was 15; two skills later consolidated
into compatibility skills — see notes below)

| Layer | Present | Planned | Status |
| --- | ---: | ---: | --- |
| Foundation Skills | 4 | 0 | complete |
| Architecture Skills | 3 | 0 | complete |
| Platform Skills | 3 | 0 | complete |
| Earth Skills | 3 | 0 | complete |

## Foundation Skills

Reusable baseline engineering behavior for any project.

- [x] `debugging`
- [x] `code-review`
- [x] `dependency-guard`
- [x] `release-checklist`

## Architecture Skills

System design, ownership, and service-boundary judgment.

- [x] `tech-lead-review`
- [x] `microservice-boundary-review`
- [x] `rabbitmq-event-review`

The former grpc-contract-review skill was consolidated into `api-contract-review`,
which now covers protobuf/gRPC/gateway and wire compatibility.

## Platform Skills

Tools, runtime, and service implementation review.

- [x] `socraticode-discovery`
- [x] `golang-service-review`
- [x] `datadog-observability`

## Specialized Skills

Reusable specialized technical skills outside the v2.0 core completion count.

- [x] `golang-project-structure`
- [x] `ui-ux-design`
- [x] `frontend-ui-review`
- [x] `clickhouse-io`

## Delivery / Infra Skills

Container, pipeline, and deployment review for the GHCR + GitHub Actions + k3s +
Kustomize + ArgoCD stack. This layer gives the devops agent a thinking layer to
reason with, the way code-review backs the reviewer agent.

Tier 1:

- [x] `cicd-pipeline-review` (absorbed the former container-build-review: Dockerfile/image build, base images, build secrets, image hygiene)
- [x] `k8s-deploy-review` (absorbed the former gitops-deploy-review: ArgoCD Applications, sync policies, git-as-source-of-truth)

Tier 2:

- [x] `incident-response`
- [x] `secrets-management`

## Earth Skills

Personal/domain-specific skills for Earth workflows and Games Labs context.

- [x] `games-labs-api-review`
- [x] `games-labs-implementation-status`
- [x] `sprint-planning`

The former seamless-provider-review skill was consolidated into `vendor-integration`,
which now covers seamless game provider callbacks, signatures, launch URLs, and round APIs.

## Compatibility Skills

These skills remain available for v1 compatibility or broader routing.

- `api-contract-review`
- `vendor-integration`

## Rule

Do not mark a skill as present until `skills/<skill-name>/SKILL.md` exists.
Run `scripts/validate-skills.sh` before release or adapter sync.

## V3 Playbooks

V3 expands Games Labs production/domain playbooks without adding broad new skills.
The completed playbooks and their status are tracked in the [V3 Completion](#v3-completion) table above; this section keeps no second list, so the two never drift.

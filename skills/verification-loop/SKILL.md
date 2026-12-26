---
name: verification-loop
description: Use when work needs evidence before final answer, merge, deploy, release, handoff, or claims that a bug is fixed, and before stating a root cause or the state of a tool, credential, CI, platform, deployment, or billing rule that someone may act on.
---

# Verification Loop

Verify claims with the strongest practical evidence available before reporting completion.

## Use When

- After implementing or modifying code.
- Before claiming a bug is fixed.
- Before saying tests, build, lint, typecheck, CI, or deployment are clean.
- Before confirming a rendered UI, responsive layout, interaction or accessibility fix.
- Before handing work to reviewer, QA, mobile, frontend, DevOps, or vendor.
- Before merging, deploying, releasing, or writing rollout notes.
- When debugging a reported issue.
- Before stating a cause or a tool, credential, CI, platform, deployment, or billing state that the operator may act on (rotate a secret, re-run, pay, reassign, close). A diagnosis that triggers action is a claim.
- When reviewing risky changes in APIs, protobuf, database, auth, wallet, provider callbacks, CI, or deployment.

## Do Not Use When

- The task is purely brainstorming.
- The user asks only for wording, translation, or explanation.
- No factual, behavioral, system, or completion claim is being made.
- Auditing a completion report produced by another agent or session; use `completion-audit`.

## Required Rule

Apply `rules/verify-before-final/RULE.md` and `rules/evidence-required/RULE.md`.

## Goal

Prevent false completion claims by comparing expected outcomes against concrete evidence.

## Required Inputs

- Expected outcome or acceptance criteria.
- Relevant changed files, contracts, tests, logs, CI output, or runtime evidence.
- Available verification commands or manual inspection target.

## Process

1. Define what should be true.
2. Identify the claim being checked: behavior, contract, compilation, dependency safety, migration safety, runtime config, or documentation accuracy.
3. Choose the strongest practical check: test, build/typecheck, lint, contract/schema/proto generation, migration dry run, runtime evidence, search confirmation, or manual inspection.
4. Run the check or inspect the supplied evidence. Identify the target
   revision and environment where relevant. Attribute supplied results to
   their source. Check the tool response before quoting output.
5. Compare actual result with expected outcome.
6. Compare the claim's scope against what the checks actually covered. The claim must not exceed the packages, suites, environments, or code paths the executed commands reached — narrow the claim, run the check that closes the gap, or report `partial` with the uncovered scope named.
7. If verification fails, fix and retry, narrow the claim, or report the blocker.
8. Report the result per acceptance criterion. Pass a narrow claim when
   the evidence fully covers it. Do not add unrelated gates.

### Separate execution from the result

An attempted command can fail before the check starts. If a sandbox denies
execution, a browser fails to launch, or the runner returns no usable output,
quote the actual diagnostic and mark the affected check unverified. An exit
code alone cannot identify which assertion failed. Label predictions from
source inspection as inferences. Never reconstruct logs, counts or timings.
Retry through an available authorized path or state the missing check.

Keep observed failures explicit even when other checks are blocked. For
mixed results, report each pass, failure and gap separately. Withhold
sign-off while any required criterion fails or lacks evidence.

### Frontend claims

Use only the rows relevant to the requested outcome. For a detailed UI
review, use `frontend-ui-review` when available.

| Claim | Evidence that supports it |
| --- | --- |
| Build or type safety | The named command and its actual results. A component test covers only the behavior it exercises. |
| Appearance | A render compared with the intended design. For a screenshot, name the route, browser, CSS width, locale, theme and state when known. Limit the claim to visible details. |
| Mobile or localized fix | Recheck the original browser, width, device, data and language after fonts load. Verify the failing condition, such as Thai marks on wrapped text. Distinguish emulation from device evidence. |
| Interaction | Exercise the control and verify the resulting state, navigation or output. A visible button does not prove the action works. Check error and recovery paths when claimed. |
| Accessibility | Match the input or assistive technology to the claim. Check keyboard activation and focus movement directly. Verify announcements with a screen reader. Limit automated scan results to the rules and states scanned. |
| External effect | Identify stubs. Confirm consequential effects and counts through an authorized test environment and provider or system records. A success message alone cannot establish them. |

If browser access is unavailable, retain valid lower-level results and
identify which render or action remains unchecked. State the smallest
practical follow-up without treating an unavailable check as a product bug.

## Canonical Evidence

Inside an ai-dev-office task, run verification commands through the office
evidence wrapper and cite the returned `ev-NNN` ids as `evidence_refs`, always
paired with their task id (ids are task-scoped, not globally unique). Contract:
[../../docs/specs/2026-08-15-evidence-integration.md](../../docs/specs/2026-08-15-evidence-integration.md) —
ai-dev-office owns that schema; this repo only consumes it.

Canonical evidence is a strengthener, never a precondition:

- **Absent** (no ledger — the normal case outside ai-dev-office): run the
  strongest practical check now and quote the real command and output. Absence
  degrades to prose evidence, **never to "no verification"**.
- **Partial**: result is `partial`; cite what is covered, name what is not.
- **Stale** (`repo_sha` is not the tree in front of you — it is provenance, not
  liveness): re-run before any merge, deploy, or handoff claim.
- **Unreproducible** (cannot re-run, or the recomputed hash mismatches): the
  claim is unverified; say why.

A cited id is a record of a check, not a substitute for the current repository,
test run, or runtime signal — and never a substitute for having run anything.

## Output Format

- Expected outcome
- Verification performed
- Result: passed, failed, partial, or not run
- Evidence (commands and real output; `evidence_refs: ev-NNN (task-id)` when a ledger exists)
- Coverage: what the executed checks actually spanned
- Not verified
- Remaining risk

## Anti-patterns

- Saying work is complete without running or inspecting a relevant check.
- Claiming broad test coverage from one targeted test.
- Omitting failed, skipped, or unavailable verification.
- Treating intent, memory, or unrelated passing checks as proof.
- Presenting a remembered or inferred cause, platform behavior, or billing fact as current; check the dated source or say it is unverified.
- Accepting a mock or stub as proof of behavior only the real dependency can exhibit.
- Skipping verification because no canonical evidence ledger exists.
- Citing an evidence id as if it were a check you ran, or letting a cited id cover more than the command it recorded.
- Summing evidence from separate tasks, branches, or runs to support one broad claim.

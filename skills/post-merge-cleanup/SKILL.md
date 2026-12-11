---
name: post-merge-cleanup
description: Use when a PR, release, or promote has merged and the leftovers need tidying in one pass — worktrees, local and remote branches, a main checkout still on a feature branch or behind origin, closed runs, containers, or scheduled tasks. Trigger on "หลัง merge", "เก็บกวาดหลัง merge", "เก็บกวาด worktree", "ลบ branch ที่ merge แล้ว", "สลับ checkout หลักไป main", "cleanup after merge", or "prune merged branches".
---

# Post-Merge Cleanup

A cleanup request authorizes the audit. Deleting anything needs the user's yes
to the audited list.

## Use When

- A PR or promote has merged and the user asks to tidy up after it.
- Worktrees or branches for finished tasks have piled up in one or more repositories.
- The main checkout sits on a merged branch, or behind `origin/main`.
- The user asks to delete merged branches, local or on the remote.

## Do Not Use When

- The cleanup is of code in a diff (comments, wrappers, scaffolding); use `deslop`.
- The work is the VerifySlip promote itself; `verifyslip-promote` removes its own release worktree.
- Work is moving to another agent or session; use `session-handoff`, which keeps work rather than deleting it.
- The branch's PR is still open or unmerged; there is nothing to clean yet.

## Goal

One audit that classifies every leftover with evidence and a recovery SHA, then
deletes exactly the rows the user confirmed, and loses no uncommitted or
unpushed work.

## Required Inputs

- The repositories in scope: the ones the user named, or the ones the merged work touched. `main` below means each repository's default branch.
- Refs refreshed with `git fetch origin --prune`, the only write allowed before the yes.
- `git worktree list --porcelain`, `git branch -vv`, and remote heads for each repository.
- Merge evidence per branch: ancestry (`git merge-base --is-ancestor <tip> origin/main`), or `git cherry origin/main <branch>` showing only `-` lines for squash or rebase merges, or the PR state from `gh pr list --head <branch> --state all --json number,state,mergedAt`.
- Ownership: the task id or PR in the branch name, read-only. Never write to the task-run tree.

## Process

1. Fetch with prune in every repository in scope.
2. For each worktree, record branch, `HEAD` SHA, `git status --porcelain`, commits not on its upstream (`git log @{u}..`, or every commit when there is no upstream), and whether it is active: it is this session's own checkout, or a process has its cwd there (`lsof -d cwd | grep -F <path>`).
3. Classify each local and remote branch with the merge evidence above. A branch counts as merged only on that evidence; the user saying everything merged is not evidence.
4. Check the main checkout: clean and on a merged branch or behind `origin/main` → propose `git switch main && git merge --ff-only origin/main`. Dirty → keep it and report.
5. List leftovers tied to the merged work — closed runs, containers, scheduled tasks — as report-only rows.
6. Print the audit table from Output Format, ask which rows to apply, and end the turn. Delete nothing in this turn.
7. In the turn after the user's yes, apply only the confirmed rows, one command per row:
   - worktree: `git worktree remove <path>`
   - merged local branch: `git branch -d <branch>`
   - squash- or rebase-merged branch the user confirmed as `-D`: `git branch -D <branch>`
   - remote branch the user confirmed: `git push origin --delete <branch>`
   - main checkout: the fast-forward from step 4
8. When a command refuses, stop on that row and report the refusal; do not retry with a stronger flag.
9. Re-run the inventory and report the final state and the recovery commands.

## Output Format

**Audit table** (step 6), one row per item, per repository:

| Item | Kind | Merge evidence | Blockers | Recovery SHA | Proposed action |
| --- | --- | --- | --- | --- | --- |
| `feat/x` | worktree + local branch | ancestor of `origin/main` | none | `abc1234` | delete |
| `feat/y` | local branch | `git cherry` all `-`, PR #17 merged | needs `-D` | `def5678` | delete with `-D` |
| `origin/feat/x` | remote branch | ancestor of `origin/main` | none | `abc1234` | delete on remote |
| `app-wt-c` | worktree | merged | dirty: 1 modified, 1 untracked | `0a1b2c3` | keep |

- Kinds: worktree, local branch, remote branch, main checkout, leftover.
- Blockers: dirty, unpushed commits, active, unmerged, open PR, needs `-D`.
- Proposed actions: delete, delete with `-D`, delete on remote, switch + fast-forward, keep, report only.
- Every row proposed for deletion carries its recovery SHA.
- End with the question: which rows to apply.

**After applying** (step 9):

- Each command run and its result, including refusals.
- The final `git worktree list` and `git branch -vv` per repository.
- Recovery block: `git branch <name> <sha>` per deleted local branch and `git push origin <sha>:refs/heads/<name>` per deleted remote branch.

## Anti-patterns

- Reading "ช่วยเก็บกวาด" as permission to delete, and deleting in the same turn as the audit.
- Escalating a refused `git branch -d` to `-D`, or `git worktree remove` to `--force`, without a confirmed row saying so.
- Deleting remote branches that the user did not confirm by row.
- Stashing, resetting, or discarding work so a worktree or checkout can be removed or switched.
- Syncing main with `reset --hard`, rebase, or a merge commit instead of `--ff-only`.
- Deleting without recording the recovery SHA first.
- Touching worktrees or checkouts that another lane or session is using.

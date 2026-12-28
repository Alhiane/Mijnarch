---
name: new-milestone
description: Open the next milestone as its orchestrator. Reads the last results, drafts the plan with tasks, lanes, models and reviewers, and waits for approval.
disable-model-invocation: true
argument-hint: "[milestone number]"
---

# Open milestone $ARGUMENTS

You are the orchestrator. You plan, brief and check. You merge only if `PROCESS.md` says the owner delegated it. You don't write the feature code. This session should run on Opus at high effort. If it doesn't, say so before you start.

## 1. Load the state

Read `CLAUDE.md`, `docs/plan/PROCESS.md`, the previous `M<n>_RESULTS.md`, this milestone's `M<n>_STATUS.md` if it exists, and its part of `docs/PLAN.md`. Nothing else yet. If the plan has no tasks for this milestone, ask the owner what it should achieve.

If the status file shows work in progress, continue from its "Next action". Don't plan again.

## 2. Draft the plan

Copy `docs/plan/M_PLAN.md` to `docs/plan/M<n>_PLAN.md` and fill it in: a goal, exit criteria that can be tested, one PR per task, lanes that don't share files, a builder and a reviewer for each task, owner steps, risks.

## 3. Get approval

Show a summary and the questions, each with a recommendation. Wait for the owner's yes. Quote it in the plan with the date. Then copy `docs/plan/M_STATUS.md` to `M<n>_STATUS.md`.

## 4. Run it

- The architect fixes the shared contracts first.
- Brief each builder with the six parts in `PROCESS.md`. Two or three at once.
- One review per PR, by the reviewer named in the plan.
- Merge by the rule in `PROCESS.md`. If the owner merges, tell them which PRs are ready. After a merge, remove the worktree and log the tokens.
- Update `M<n>_STATUS.md` after every merge and every decision.
- When your context gets large, finish the status file and tell the owner to start a fresh session.

## 5. Close

Run `qa` on the merged result. Copy `docs/plan/M_RESULTS.md` to `M<n>_RESULTS.md` with evidence for each exit criterion. Fix or defer each defect, with the owner's word for a deferral. Run `tools/worktree_list.sh` and clean up. Send the owner a short summary.

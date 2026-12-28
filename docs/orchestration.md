# How the orchestration works

For work that lasts weeks and has several parts moving at once. For anything smaller, one session and a good plan are enough.

## The shape

```text
You
 └─ Coordinator session (Opus)            optional, lives for the whole project
     └─ Orchestrator session (Opus, high effort)     one per milestone
         ├─ architect       (Opus)     contracts and ADRs, before the build
         ├─ builder         (Sonnet)   one task, one worktree, one PR
         ├─ builder         (Sonnet)   another task, other files
         ├─ reviewer        (Sonnet)   normal PRs
         ├─ risk-reviewer   (Opus)     state, payments, auth, data
         └─ qa              (Sonnet)   runs the tests, reads the summary
```

- **The orchestrator doesn't write the code.** It plans, writes briefs, assigns and checks. It merges only when you've delegated that.
- **The coordinator** talks to you and passes decisions on, so the orchestrator's context stays on the work. Skip it until you have more than one long session.
- **Agents report to the session that started them.** They don't start agents of their own. The agent files here leave the `Agent` tool out, which enforces it.

## One milestone

1. **Start fresh:** `claude --model opus --effort high`, then `/new-milestone`.
2. **Plan.** It drafts `docs/plan/M<n>_PLAN.md`: goal, exit criteria, tasks, who builds, who reviews, risks.
3. **You approve the plan.** No code before that.
4. **Contracts first.** The architect fixes the shared parts: data shapes, events, names, interfaces.
5. **Build in lanes.** Each lane owns its files. Two agents never edit the same file.
6. **Review, fix, merge.** One review per PR, one fix round.
7. **Test the merged result,** not only each branch.
8. **Close.** `M<n>_RESULTS.md` has evidence for every exit criterion. Remove the worktrees. They sit in `.claude/worktrees/`, which belongs in `.gitignore`.

The next milestone starts with a new session that reads these files. That's the trick: **state lives in the repo, so any session can be replaced.**

## The brief

An agent knows only what its brief says. Mine have six parts:

```text
ROLE: builder
GOAL: <one outcome a user would notice>
INPUTS: <the task, its ADRs, the files to change>
CONSTRAINTS: <the rules most likely to be broken here, first>
ACCEPTANCE: <bullets that can be tested>
OUTPUT: <branch name, PR, anything special>
```

And always these lines:

- Run `tools/gates.sh` before every push.
- Stay in your files. Report anything outside them, don't edit it.
- Don't start other agents.
- Secrets come from the environment and are never written or printed.

## The review

The reviewer scores each area 0, 1 or 2. **Any 0 blocks the merge.** Blockers are listed apart from small remarks, each with the file, the line and a concrete way it fails.

Areas: matches the task, correctness, edge cases, tests, security, performance, code quality. Add your own: accessibility, design, compliance.

## Saving tokens without losing quality

- **Two or three builders at once.** Five used up a whole five-hour limit.
- **Load less.** A task needs its brief, its ADRs and the files it changes, not all the docs.
- **Quiet output.** `gates.sh` prints one line per check, and details only for a failure.
- **Let scripts run the tests.** The agent reads the summary, not every log. One test agent that ran scripts one by one made over 90 tool calls, and each call resends the context.
- **Fresh agent for a big fix.** Over about 150k tokens, start a new agent that reads the review on the PR instead of resuming the old one.
- **Hand off early.** A long orchestrator session costs more per step than any agent. Update `M<n>_STATUS.md` and start a new one.
- **Measure.** I log tokens, blockers and fix rounds per PR. Before these rules I had about 1.2 blockers per PR at first review, and about 0.7 after. The PRs weren't the same kind, so take it as a hint, not proof.

If quality drops, undo the last saving first.

## What stays with you

- Approving plans and designs
- Changing an ADR
- Anything that spends money, publishes or can't be undone
- Steps only a person can take: sign-ins, one-time codes, bot checks

Merging can be delegated once you trust the reviews. I let the orchestrator merge when CI is green and the review has no zeros, and it sends me a summary. On smaller projects I merge myself.

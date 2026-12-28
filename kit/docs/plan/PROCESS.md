# How the team works

For orchestrators and agents. `CLAUDE.md` and the ADRs win over this file.

## Roles

| Role | Model | Does | Never |
|---|---|---|---|
| Owner | a person | Decisions, approvals, steps only a person can take | Checks an agent can run |
| Orchestrator | Opus, high effort | Plans, briefs, checks, status, and merges if delegated below | Writes feature code |
| `architect` | Opus | Contracts and ADR proposals | Builds the feature |
| `builder` | Sonnet | One task, one PR | Edits files outside its brief |
| `reviewer` | Sonnet | Normal PRs | Reviews its own code |
| `risk-reviewer` | Opus | State, payments, auth, data | Reviews its own code |
| `qa` | Sonnet | Runs the checks | Fixes the code |

A PR that mixes normal and risky changes goes to `risk-reviewer`.

## Merging

{{MERGE_RULE: "The owner merges." or "The orchestrator merges when CI is green and the review has no zeros, then sends the owner a summary. Delegated by the owner on DATE: QUOTE."}}

## Briefs

```text
ROLE:
GOAL:
INPUTS:
CONSTRAINTS:
ACCEPTANCE:
OUTPUT:
```

Every brief also says: run `tools/gates.sh` before every push, stay in your files, don't start other agents, secrets only from the environment, no AI attribution.

## Limits

- At most three agents at once. Near a usage limit, start no new ones.
- One review per PR. Look again only at blockers.
- Resume an agent only under about 150k tokens. Over that, start a fresh one that reads the review on the PR.
- A fresh orchestrator for each milestone, and again when its context gets large.

## Git

- One worktree per builder. Remove it after the merge.
- When `main` moves, merge it into the branch.
- Check each PR for files outside its lane.

## Owner's time

- Ask for everything at once, each question with a recommendation.
- For a missing permission, give the exact command or click path.
- Quote the owner's decisions with the date. An approval covers one action, once.

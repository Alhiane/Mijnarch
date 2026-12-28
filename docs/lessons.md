# Lessons

Each one is a mistake that became a rule. If a rule has no check behind it, it's a habit, and habits fail.

| What happened | The rule |
|---|---|
| Agents started coding on a half-understood task | Plan first, approval, then code |
| My to-do list had 25 hours of work that agents could mostly do | I only get decisions, approvals and steps a person must take, with the exact command or click path |
| A decision changed a little each time it was passed on | Quote the owner's words and the date. Don't rephrase or widen them |
| One orchestrator ran a whole milestone in one context and got slow and expensive | A fresh orchestrator per milestone, handing off through the status file |
| Five agents at once hit the usage limit | Two or three at most |
| An agent started its own agent | The `Agent` tool is left out of every agent's tools |
| Two agents edited the same file | One owner per file. Shared contracts land first |
| Over 130 git worktrees were left behind | Remove the worktree after each merge. `tools/worktree_list.sh` shows the leftovers |
| UI changes merged without being seen, and needed fixes later | No UI PR merges without a screenshot or a passing flow |
| Tests failed and the code got blamed | Check the test first, then the code |
| Messages between sessions crossed | The status file wins over the chat |
| An approval was read too widely | An approval covers that one action, that one time |
| Dates slipped three times | Measure how long each milestone took and re-plan the rest from that |

Add your own after each milestone: what happened, the rule, and the check that enforces it.

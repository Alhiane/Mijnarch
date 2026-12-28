# How I start Claude in a project

Most of the work happens before the first line of code. A clear repo is what makes the agents good.

## A new project

1. **Write the PRD.** What it does, for whom, what v1 includes, what it never will. The "not planned" part matters most, because it stops Claude from adding things.
2. **Write the first ADRs.** Stack, data, auth, hosting, anything you'd hate to change later. One page each.
3. **Write the plan.** Tasks the size of one PR, in build order, each with acceptance criteria you can check. List your own tasks too: accounts, keys, content, approvals.
4. **Write `CLAUDE.md`.** Rules, commands, and pointers to the three above.
5. **Kick off.** Start a session, tell Claude to read all of it and reply with a plan. No code until you approve it.

The `/kickoff` skill in this kit walks through steps 1 to 5 with you.

### The kickoff message

This is the shape I use for a first long run:

```text
Build <project> v1 as described in this repo. First read CLAUDE.md, docs/PRD.md
and every ADR in docs/adr/.

Work through the milestones in docs/PLAN.md in order. After each one, run its
checks, fix failures, and commit as "M<n>: <title>".

Record assumptions as new ADRs. Put anything only I can do in
docs/OPEN_QUESTIONS.md. Never push, never deploy.

Finish with a short summary: what works, what doesn't, what is untested, and the
commands for me to try it.
```

Each milestone names its own check, for example "`make test` is green for these three scenarios". Claude then knows when it's done without asking you.

## An existing project

1. Run `/init`. Claude reads the code and drafts a `CLAUDE.md` with the commands and conventions it finds.
2. Use `SETUP.md` from this kit to add what `/init` can't know: your rules, your decisions, your limits.
3. Write ADRs only for the decisions people keep asking about.

## What goes in CLAUDE.md

| Put in | Leave out |
|---|---|
| What the project is, in two lines | The full spec (that's the PRD) |
| Commands that really work | Anything Claude can see in the code |
| Rules that would break something if ignored | General advice like "write clean code" |
| What Claude must never do | Why each rule exists (that's the ADR) |
| Where the docs are, and when to read each one | Long docs pasted in |

Three things I put in every one:

- **Never push to `main`.** Branch and PR for everything.
- **ADRs are binding.** If a task conflicts with one, stop and say so.
- **When unsure, ask or write it in `OPEN_QUESTIONS.md`.** Don't decide product, price or legal questions alone.

## What goes where

| You want | Use |
|---|---|
| A rule for every session | `CLAUDE.md` |
| A rule for some files only | `.claude/rules/` with a `paths` field |
| A procedure to repeat: verify, release, open a milestone | A skill in `.claude/skills/` |
| A role with its own model and tools | An agent in `.claude/agents/` |
| Something that must be blocked, not just discouraged | `permissions.deny` in `.claude/settings.json` |
| A decision and its reason | An ADR in `docs/adr/` |

A rule in `CLAUDE.md` is a request. A deny rule, a check in `gates.sh` or a CI job is enforced. When a rule matters, add the check. Deny rules match the command as it is written, so also protect `main` in your Git host.

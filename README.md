# Claude starter kit

How I set up Claude Code in a project, and the files to do the same in yours.

The idea in one line: **a strong model plans and reviews, a faster model writes the code, and everything they agree on lives in the repo, not in a chat.**

## Quick start

1. From your project's root folder, clone this next to it:

   ```bash
   git clone --depth 1 https://github.com/Alhiane/Mijnarch ../claude-starter-kit
   ```

2. Start Claude Code in your project, with access to the kit:

   ```bash
   claude --model opus --effort high --add-dir ../claude-starter-kit
   ```

3. Paste this:

   ```text
   Read ../claude-starter-kit/SETUP.md and follow it for this project.
   Show me the plan first. Don't write any file until I say yes.
   ```

Claude reads your project, asks a few questions, shows which files it wants to add, and waits. Files you already have are merged into, not replaced.

## How I work

1. **Write down the project before any code.** What it is, what it isn't, the decisions already made, and a plan cut into tasks the size of one pull request.
2. **Keep `CLAUDE.md` short.** Every session loads it, so it holds only rules, commands and pointers to the docs.
3. **Record each decision as an ADR** (a one-page note: context, decision, consequences). Claude can propose a change to one, but never work around it.
4. **Plan, approve, then build.** Claude replies with a plan. I say yes. Then it codes.
5. **One task, one branch, one PR.** Never a push to `main`.
6. **Checks before every push.** One script runs them all and prints one line per check.
7. **A reviewer never reviews its own code.**
8. **My time goes to decisions.** Whatever an agent can do, an agent does. I get decisions, approvals, and steps only a person can take.

## Which model does what

| Job | Model | Why |
|---|---|---|
| Orchestrator: plans, writes briefs, checks the work | Opus, high effort | A wrong plan costs days |
| Architecture and decisions | Opus | Hard to undo later |
| Review of risky code: state, payments, auth, data | Opus | It found real bugs in this kind of PR again and again |
| Writing code from a clear brief | Sonnet | The thinking is already in the brief |
| Tests, docs, repetitive work, simple reviews | Sonnet | Easy to check against a list |

Two rules go with it:

- **Set the model for every agent.** Without it, a subagent runs on the same model as the session that started it.
- **Set the effort yourself.** Recent Opus models start at `medium`. I run the orchestrator at `high`.

## Pick your size

| | Solo | Orchestrated |
|---|---|---|
| Good for | Most projects | Weeks of work, several parts at once |
| Sessions | One, task by task | One orchestrator per milestone, with agents under it |
| Who merges | You | The orchestrator, once you delegate it |
| Files | `CLAUDE.md`, `docs/`, `verify` skill, `gates.sh` | All of that, plus agents, milestone files and `PROCESS.md` |

Start solo. Move up when one session can't hold the work any more.

## What's in here

| Path | What it is |
|---|---|
| `SETUP.md` | Instructions for your Claude. It adapts the kit to your project |
| `docs/start-a-project.md` | How I start Claude in a new or existing project |
| `docs/orchestration.md` | How the orchestrator, agents, briefs and reviews work together |
| `docs/lessons.md` | What went wrong, and the rule each mistake became |
| `kit/` | The files that go into your project, laid out as they'd sit in its root |

## Where this comes from

Most of it comes from my own projects: a Shopify theme, a WordPress plugin, a Laravel app, a macOS app and a developer tool. The largest, the theme, ran for 42 days with 11 milestones and about 300 merged PRs. The files here are generic versions, with everything specific to those projects taken out.

A few things were added for this kit and are general advice, not something I've run for months:

- `SETUP.md` and the solo or orchestrated choice
- `effort` and `isolation: worktree` in the agent files (I set the effort on the session and made the worktrees by hand)
- the rules in `settings.json` that block reading `.env` files
- the `/init` tip for existing projects

Model names and file formats were checked against the [Claude Code docs](https://code.claude.com/docs/en/sub-agents) on 28 December 2026. The files say `opus` and `sonnet`, not version numbers, so they follow new releases.

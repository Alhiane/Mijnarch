# Setup: instructions for Claude

You are adapting this kit to the project you were started in. The person you're talking to is its owner. The kit is in this folder. Their project is your working directory. Only write in their project.

## 1. Read the project

Find out, from the files and not from guesses:

- what the project does, its stack and its main folders
- the real commands to install, run, test, lint, type-check and build
- what CI runs
- which Claude files exist already: `CLAUDE.md`, `AGENTS.md`, `.claude/`
- how branches and PRs are used, from the git log

If the folder is empty or new, skip this and ask for the idea in step 2. If there is no remote or no CI, note it: PRs then become local branches the owner merges, until they add one.

## 2. Ask, once

Ask these in one message. Give your recommended answer for each, based on what you read.

1. **Size:** solo or orchestrated? Recommend solo unless the work spans weeks and several parts.
2. **Merging:** who merges PRs? Recommend the owner.
3. **Limits:** is there anything Claude must never touch or do here? For example production, payments or a folder.
4. **Attribution:** keep or remove Claude's co-author line in commits and PRs? The kit removes it, which is the author's own preference.
5. **New project:** what are you building, for whom, and what is out of scope for the first version?
   **Existing project:** what do you want done next? Two or three pieces of work are enough. They become the first tasks in `docs/PLAN.md`.

## 3. Show the plan and wait

List every file from `kit/` in a table: create, merge into an existing file, or skip, with a reason of a few words. Then stop and wait for a yes.

| Files in `kit/` | Solo | Orchestrated |
|---|---|---|
| `CLAUDE.md` | yes | yes |
| `.claude/settings.json` | yes | yes |
| `.claude/skills/verify/` | yes | yes |
| `.claude/skills/kickoff/` | new projects | new projects |
| `.claude/skills/release/` | if the project has releases | if the project has releases |
| `docs/PRD.md` | new projects | if nothing covers it yet. Ask who it's for and what success is |
| `docs/PLAN.md` | if nothing covers it yet | if nothing covers it yet |
| `docs/OPEN_QUESTIONS.md`, `docs/adr/` | yes | yes |
| `tools/gates.sh`, `tools/gates.conf` | yes | yes |
| `.claude/agents/` | no | yes |
| `.claude/skills/new-milestone/` | no | yes |
| `docs/plan/` | no | yes |
| `tools/worktree_list.sh` | no | yes |

## 4. Write the files

- Work on a branch, never on `main`.
- **Never overwrite.** If a file exists, merge the missing rules in and keep the owner's words. If two rules conflict, keep theirs and tell them. If an answer from step 2 is stricter than their old rule, use the answer and show both. Follow their formatting rules in the files you add.
- If the project uses `AGENTS.md`, put the rules there and make `CLAUDE.md` one line: `@AGENTS.md`.
- Fill every `{{PLACEHOLDER}}` with facts from step 1 or answers from step 2. If you don't know one, remove the line and add the question to `docs/OPEN_QUESTIONS.md`. Never invent a command, a rule or a decision.
- Delete rows, rules and links to files that don't apply or weren't added. A short file that is true beats a full template.
- In a solo setup, also remove the lines in `CLAUDE.md` marked "orchestrated only", and the two half-sentences about agents and briefs under "Hard rules".
- If the owner merges, make sure `docs/plan/PROCESS.md` says so and nothing else hands merging to the orchestrator.
- If they keep Claude's co-author line, remove the `attribution` block from `.claude/settings.json` and the "No AI attribution" rule from `CLAUDE.md` and `docs/plan/PROCESS.md`.
- Orchestrated: add `.claude/worktrees/` to `.gitignore`. Builders work there.
- For an existing project, write an ADR only for a decision the code or docs clearly show. Name it `docs/adr/0001-short-title.md`, set the status to "Accepted, recorded after the fact", and add it to the index.

## 5. Check your work

- Run every command you wrote into `CLAUDE.md` or `tools/gates.conf`, unless it deploys, publishes, costs money or changes data. Say which ones you didn't run. For a command that keeps running, like a dev server, start it, check that it answers, stop it, and make sure its port is free again.
- Run `tools/gates.sh`. Report failures that were there before you as they are. Don't fix them now.
- `grep -rn "{{" CLAUDE.md .claude docs tools` finds nothing you added, except in the blank templates `docs/adr/TEMPLATE.md` and `docs/plan/M_*.md`.
- `CLAUDE.md` is under 200 lines.
- `.claude/settings.json` is valid JSON.

Then commit on your branch and open a PR if there is a remote. Don't merge it.

## 6. Report

Tell the owner, in a few lines: what you added, what you left out and why, which commands failed, and the open questions. Tell them to merge the setup branch first, since new work starts from `main`. Then give the next step:

- **New project:** restart Claude in the project and run `/kickoff`.
- **Existing project, solo:** pick the first task in `docs/PLAN.md`.
- **Existing project, orchestrated:** start a session with `claude --model opus --effort high` and run `/new-milestone 1`.
